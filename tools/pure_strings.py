#!/usr/bin/env python3
"""pure_strings.py - ZERO-DEPENDENCY string oracle (the front-load pass).

Unlike extract_strings.py (provenance: only strings referenced by an already-NAMED draw function, so it
runs LATE), this is a PURE scan: decode every NUL-terminated ASCII blob in each bank, keep the ones that
pass a strict English/text filter, and (a) classify each bank text vs graphics vs code, (b) emit msg_*
labels. It has no dependency on any sub being named -> run it FIRST so strings clarify subs as you walk
them (the "label data earlier in the pipeline" lesson: a sub that references msg_recruit IS cmd_recruit).

Base: data banks are read through the $A000 window in this MMC5 family (bank_base=$A000; verified window
"2"=$A000 in call_in_bank refs). Fixed bank 31 = $E000, bank 30 = $C000, $8000-lib banks = $8000. If the
label-walk later shows a string is addressed at a different base, shift that bank's keys by 0x2000.

Usage: py -3 pure_strings.py            # classify banks + sample
       py -3 pure_strings.py --toml     # emit per-bank [prg.bankN] msg_ lines (text banks only)
       py -3 pure_strings.py --apply     # insert them into mesen-labels.toml
"""
import sys, re
from pathlib import Path

ROOT = Path(r"C:\Users\Chris.Isaacson\bk-decompiler")
ROM  = (ROOT / "Bandit Kings of Ancient China (USA).nes").read_bytes()
TOML = ROOT / "mesen-labels.toml"
INES = 16
BANKS_AT_8000 = {0, 1, 9, 12, 14, 26}

def base_of(b):
    if b == 31: return 0xE000
    if b == 30: return 0xC000
    if b in BANKS_AT_8000: return 0x8000
    return 0xA000

VOWELS = set(b"aeiouAEIOU")

def is_text(raw):
    """Strict English/text filter — separates real strings from tile/CHR data misread as ASCII."""
    if len(raw) < 4: return False
    if sum(1 for x in raw if 32 <= x < 127) < 0.98 * len(raw): return False
    letters = [x for x in raw if 65 <= x < 91 or 97 <= x < 123]
    if len(letters) < 0.45 * len(raw): return False
    # reject runs dominated by one repeated char (MMMMMM, JJJJ) -> tile/attribute data
    from collections import Counter
    if max(Counter(raw).values()) > 0.5 * len(raw): return False
    if not re.search(rb'[A-Za-z]{3}', raw): return False           # a real 3-letter word run
    # a run with no space must still look word-like: needs a vowel, and not be all-lowercase-consonant noise
    if b' ' not in raw:
        if not any(x in VOWELS for x in raw): return False
        vr = sum(1 for x in raw if x in VOWELS) / len(letters)
        if not (0.12 <= vr <= 0.75): return False
    return True

def scan_bank(b):
    """Yield (cpu_addr, text) for NUL-terminated ASCII blobs passing is_text."""
    base = base_of(b)
    off = INES + b * 0x2000
    d = ROM[off:off + 0x2000]
    i = 0
    while i < len(d):
        if d[i] == 0:
            i += 1; continue
        j = i
        while j < len(d) and d[j] != 0 and 32 <= d[j] < 127:
            j += 1
        raw = d[i:j]
        if d[j] if j < len(d) else 0:      # not NUL-terminated (hit non-printable) -> likely data
            terminated = (j < len(d) and d[j] == 0)
        else:
            terminated = True
        if terminated and is_text(raw):
            yield base + i, raw.decode('latin1')
        i = j + 1 if (j < len(d) and d[j] == 0) else j + 1

def slug(txt):
    t = re.sub(r'%[0-9]*[dsxc]', '', txt)
    t = re.sub(r'[^A-Za-z0-9 ]', ' ', t).strip().lower()
    words = [w for w in t.split() if w][:5]
    return ("_".join(words) or "blank")[:40]

def all_banks():
    per = {}
    for b in range(32):
        rows = list(scan_bank(b))
        if rows: per[b] = rows
    return per

def main():
    per = all_banks()
    # bank classification: text banks are dominated by clean strings
    if not ("--toml" in sys.argv or "--apply" in sys.argv):
        print(f"{'bank':>4} {'strings':>7}  verdict / sample")
        print("-" * 78)
        for b in sorted(per):
            n = len(per[b]); sample = " | ".join(t[:22] for _, t in per[b][:3])
            verdict = "TEXT" if n >= 20 else ("some text" if n >= 5 else "sparse")
            print(f"{b:>4} {n:>7}  [{verdict:9}] {sample}")
        print("-" * 78)
        print("graphics/tile banks (few/no clean strings) get NO labels; text banks -> --apply")
        return
    # emit only for banks that are clearly text (>=20 clean strings) OR the fixed bank
    TEXT_BANKS = {b for b in per if len(per[b]) >= 20} | ({31} if 31 in per else set())
    blocks = {}
    for b in sorted(TEXT_BANKS):
        seen = {}; bl = [f"# --- strings (pure_strings.py: oracle=decoded ASCII, base=${base_of(b):04X}; base to verify in walk) ---"]
        for a, t in per[b]:
            nm = "msg_" + slug(t)
            if nm in seen: nm = f"{nm}_{a:04x}"
            seen[nm] = 1
            cm = t.replace('"', "'").replace("\\", "/")[:70]
            bl.append(f'"0x{a:04X}" = {{ name = "{nm}", comment = "{cm}" }}')
        blocks[b] = bl
    if "--toml" in sys.argv:
        for b in sorted(blocks):
            print(f"\n[prg.bank{b}]  ({len(blocks[b])-1} strings)")
            print("\n".join(blocks[b]))
        return
    # --apply: insert each block after its [prg.bankN] header (create the section if absent)
    lines = TOML.read_text(encoding="utf-8").splitlines()
    present = set()
    for ln in lines:
        m = re.match(r'\s*\[prg\.bank(\d+)\]\s*$', ln)
        if m: present.add(int(m.group(1)))
    out, applied = [], 0
    for ln in lines:
        out.append(ln)
        m = re.match(r'\s*\[prg\.bank(\d+)\]\s*$', ln)
        if m and int(m.group(1)) in blocks:
            out.extend(blocks[int(m.group(1))]); applied += len(blocks[int(m.group(1))]) - 1
    # append sections that didn't exist yet
    for b in sorted(blocks):
        if b not in present:
            out.append(f"\n[prg.bank{b}]")
            out.extend(blocks[b]); applied += len(blocks[b]) - 1
    TOML.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"applied {applied} string labels across {len(blocks)} text banks: {sorted(blocks)}")

if __name__ == "__main__":
    main()
