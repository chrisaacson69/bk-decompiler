#!/usr/bin/env python3
"""ref_strings.py - REFERENCED-string resolver (the code-usage-oracle string pass).

pure_strings.py front-loads plain NUL-ASCII blobs but skips (a) banks under its 20-string threshold and
(b) strings that begin with an ESC control sequence (0x1B ...) or %-format specifier. This pass closes
that gap using the *reference* as the oracle: every raw 0xADDR the decompiled banks still emit is decoded
straight from the ROM. If the bytes at ADDR (in the owning bank's window) decode to clean text -> it is a
string (msg_/fmt_ label); otherwise it is a data table, reported for the table pass.

Owner-bank disambiguation is by GROUND TRUTH: an $8000-lib bank that references an $A000-window address is
really pointing into its co-resident $A000 partner's window (12<->13, 14<->15, 8->1, 2/10/11->9). We try
every candidate owner and keep whichever bank actually holds clean text at that offset.

Usage: py -3 ref_strings.py            # report string/table split + samples
       py -3 ref_strings.py --apply    # merge msg_ labels into mesen-labels.toml (owner bank sections)
"""
import sys, re
from pathlib import Path

ROOT = Path(r"C:\Users\Chris.Isaacson\bk-decompiler")
ROM  = (ROOT / "Bandit Kings of Ancient China (USA).nes").read_bytes()
TOML = ROOT / "mesen-labels.toml"
DECDIR = Path(r"C:/Users/CHRIS~1.ISA/AppData/Local/Temp")   # v<bank>.c decompiles
INES = 16
BANKS_AT_8000 = {0, 1, 9, 12, 14, 26}
# co-resident partners (an $8000-lib bank's $A000 refs live in these $A000 banks)
CORES = {2:[9],10:[9],11:[9],8:[1],12:[13],13:[12],14:[15],15:[14]}
BANKS = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,26,30,31]

def base_of(b):
    if b == 31: return 0xE000
    if b == 30: return 0xC000
    if b in BANKS_AT_8000: return 0x8000
    return 0xA000

def in_window(b, addr):
    lo = base_of(b); return lo <= addr < lo + 0x2000

def rom_off(b, addr): return INES + b*0x2000 + (addr - base_of(b))

WORD = re.compile(r"[A-Za-z][A-Za-z0-9 ,.'%!?:;()/&-]{3,}")
CTRL = {0x1B, 0x0A, 0x01, 0x09}   # ESC-seq, newline, field-sep, tab
def decode(b, addr):
    """Return (visible_text, longest_word_run) decoding ROM at addr in bank b's window, until NUL."""
    off = rom_off(b, addr)
    raw = ROM[off:off+200]
    end = raw.find(0)
    if end == -1: end = len(raw)
    run = raw[:end]
    vis = ''.join(chr(x) for x in run if 32 <= x < 127)
    runs = WORD.findall(vis)
    longest = max(runs, key=len) if runs else ""
    return vis, longest.strip()

def starts_clean(b, addr):
    """True if a real string BEGINS at addr: the bytes up to the first letter are only control/printable
    (not a data table whose text belongs to a later record). Rejects table-byte false positives."""
    off = rom_off(b, addr)
    raw = ROM[off:off+200]
    end = raw.find(0)
    if end == -1 or end < 4: return False
    run = raw[:end]
    if len(run) > 120: return False
    # prefix before the first ASCII letter must be small and control/printable only
    i = 0
    while i < len(run) and not (65 <= run[i] < 91 or 97 <= run[i] < 123):
        if not (run[i] in CTRL or 32 <= run[i] < 127): return False   # binary byte -> data table
        i += 1
        if i > 6: return False                                        # letters too deep -> later record
    # whole run must be mostly printable-or-control (reject tile/CHR noise)
    good = sum(1 for x in run if 32 <= x < 127 or x in CTRL)
    return good >= 0.92 * len(run)

def is_string(longest):
    if len(longest) < 4: return False
    letters = sum(1 for c in longest if c.isalpha())
    if letters < 3: return False
    if not any(c in "aeiouAEIOU" for c in longest): return False
    return True

def owner(bank, addr):
    """Candidate owner banks for a referenced address."""
    if addr >= 0xE000: return [31]
    if 0xC000 <= addr < 0xE000: return [30]
    cands = []
    if in_window(bank, addr): cands.append(bank)
    for p in CORES.get(bank, []):
        if in_window(p, addr) and p not in cands: cands.append(p)
    # $A000 window strings referenced by any $8000-lib w/o an explicit map: fall back to same idx? skip.
    return cands

def slug(txt):
    t = re.sub(r'%[0-9]*[dsxc]', '', txt)
    t = re.sub(r"[^A-Za-z0-9 ]", ' ', t).strip().lower()
    words = [w for w in t.split() if w][:5]
    return ("_".join(words) or "str")[:40]

# text-drawing functions: an address arg to one of these IS a string (the code-usage oracle).
TEXTFN = re.compile(r'\b(render_text(_2x)?|draw_label_de6c(_2)?|draw_format(_2x)?|draw_titled_de6[48c]|draw_label)\s*\(')
def collect_refs():
    """Collect (bank -> set(addr)) but ONLY addresses that appear as an arg to a text-drawing fn.
    This excludes dispatch tables (called: `((..+addr))(...)`), filter callbacks (arg to select_*),
    and byte/word data tables (`*(byte*)((..+addr))`) -- which is where the false positives came from."""
    refs = {}
    for b in BANKS:
        cf = DECDIR / f"v{b}.c"
        if not cf.exists(): continue
        s = refs.setdefault(b, set())
        for line in cf.read_text(errors='ignore').splitlines():
            if not TEXTFN.search(line): continue
            # DIRECT-arg position only: `fn(0xADDR` or `, 0xADDR,` / `, 0xADDR)`.
            # Excludes `(idx << 1) + 0xADDR` string-pointer TABLES (preceded by `+ `, not `(`/`,`).
            for m in re.findall(r'[(,]\s*0x([89ABCDEF][0-9A-Fa-f]{3})\s*[),]', line):
                s.add(int(m,16))
    return refs

def existing_labels():
    """addr set already labeled per bank-section, to avoid duplicates."""
    have = {}  # bank -> set(addr)
    cur = None
    for ln in TOML.read_text(encoding='utf-8').splitlines():
        m = re.match(r'\s*\[prg\.bank(\d+)\]', ln)
        if m: cur = int(m.group(1)); have.setdefault(cur, set()); continue
        m2 = re.match(r'\s*"0x([0-9A-Fa-f]+)"', ln)
        if m2 and cur is not None: have[cur].add(int(m2.group(1),16))
    return have

def collect_all_refs():
    """Every raw ROM ref, regardless of calling context (for the --all recall pass)."""
    refs = {}
    for b in BANKS:
        cf = DECDIR / f"v{b}.c"
        if not cf.exists(): continue
        refs[b] = set(int(m,16) for m in re.findall(r'0x([89ABCDEF][0-9A-Fa-f]{3})', cf.read_text(errors='ignore')))
    return refs

def main():
    ALL = "--all" in sys.argv
    refs = (collect_all_refs() if ALL else collect_refs()); have = existing_labels()
    strings = {}   # owner_bank -> {addr: text}
    tables  = {}   # bank -> set(addr) (no clean text at any candidate)
    seen = set()
    for bank, addrs in refs.items():
        for a in sorted(addrs):
            cands = owner(bank, a)
            best = None
            for ob in cands:
                vis, longest = decode(ob, a)
                # --all uses the strict starts-at-addr gate (recall over all refs w/o context);
                # default uses the text-fn-context oracle (already precise)
                if is_string(longest) and (starts_clean(ob, a) if ALL else True):
                    best = (ob, longest); break
            if best:
                ob, txt = best
                if a in have.get(ob, set()):   # already labeled in owner section
                    continue
                strings.setdefault(ob, {})[a] = txt
            else:
                tables.setdefault(bank, set()).add(a)
    ns = sum(len(v) for v in strings.values()); nt = sum(len(v) for v in tables.values())
    if "--apply" not in sys.argv:
        print(f"resolved STRINGS (new): {ns} across banks {sorted(strings)}")
        print(f"remaining TABLE/DATA refs: {nt} across banks {sorted(tables)}")
        for ob in sorted(strings):
            print(f"\n[prg.bank{ob}] +{len(strings[ob])} strings, sample:")
            for a in sorted(strings[ob])[:4]:
                print(f'   ${a:04X}  {strings[ob][a][:50]!r}')
        return
    # --apply: build per-owner-bank msg_ blocks, merge after each [prg.bankN] header
    blocks = {}
    for ob in sorted(strings):
        seen_nm = {}; bl = ["# --- referenced strings (ref_strings.py: code-usage oracle, decoded from ROM) ---"]
        for a in sorted(strings[ob]):
            txt = strings[ob][a]
            nm = "msg_" + slug(txt)
            if nm in seen_nm: nm = f"{nm}_{a:04x}"
            seen_nm[nm] = 1
            cm = txt.replace('"',"'").replace("\\","/")[:70]
            bl.append(f'"0x{a:04X}" = {{ name = "{nm}", comment = "{cm}" }}')
        blocks[ob] = bl
    lines = TOML.read_text(encoding='utf-8').splitlines()
    present = set(int(m.group(1)) for m in (re.match(r'\s*\[prg\.bank(\d+)\]', l) for l in lines) if m)
    out = []; applied = 0; done = set()   # insert after the FIRST matching header only (file has dup headers)
    for ln in lines:
        out.append(ln)
        m = re.match(r'\s*\[prg\.bank(\d+)\]\s*$', ln)
        if m and int(m.group(1)) in blocks and int(m.group(1)) not in done:
            b = int(m.group(1)); out.extend(blocks[b]); applied += len(blocks[b]) - 1; done.add(b)
    for ob in sorted(blocks):
        if ob not in present:
            out.append(f"\n[prg.bank{ob}]"); out.extend(blocks[ob]); applied += len(blocks[ob]) - 1
    TOML.write_text("\n".join(out) + "\n", encoding='utf-8')
    print(f"applied {applied} referenced-string labels across banks {sorted(blocks)}")

if __name__ == "__main__":
    main()
