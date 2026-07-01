#!/usr/bin/env python3
"""walk_order.py <bank> - intra-bank leaves-first order + the co-resident-call gap report.

For a single bytecode bank: build the call graph AMONG its own subs, emit a leaves-first order (a sub
whose intra-bank callees are all placed comes next), and -- the key bit -- list every CALL_abs that leaves
this bank's own window. Those are the "assumes another bank is loaded" calls: targets in the fixed region
($C000-$FFFF) resolve already (named floor/OS); targets in the OTHER paged window ($8000 vs $A000) are
CO-RESIDENT calls that only resolve once we add a `coresident_<bank>` hint in games.toml (which merges
the partner bank's labels into this bank's decompile scope). Run this before walking a bank so the gap
is explicit, not a surprise mid-walk.

Usage: py -3 walk_order.py <bank>
"""
import sys, re, subprocess
from pathlib import Path
sys.path.insert(0, r"C:\Users\Chris.Isaacson\koei-nes\tools")
import koei_vm as K

GAME = "bk"; cfg = K.game_cfg(GAME)
TMP = Path(r"C:\Users\CHRIS~1.ISA\AppData\Local\Temp")
B8000 = set(cfg.get("banks_at_8000", []))

def win(bank):
    if bank in B8000: return 0x8000
    if bank == 30: return 0xC000
    if bank == 31: return 0xE000
    return 0xA000

def main():
    bank = int(sys.argv[1])
    base = win(bank)
    asm = TMP / f"wo_{bank}.asm"
    subprocess.run(["py","-3","koei_vm.py","disasm",GAME,str(bank),str(asm)],
                   capture_output=True, text=True, cwd=r"C:\Users\Chris.Isaacson\koei-nes\tools")
    text = asm.read_text(encoding="utf-8", errors="replace")
    parts = re.split(r'^; sub \$([0-9A-Fa-f]+).*$', text, flags=re.M)
    subs = [int(parts[i], 16) for i in range(1, len(parts), 2)]
    subset = set(subs)
    labs = {a: n for a, (n, _c) in K.bank_scoped_labels(cfg, bank).items()}
    calls = {}; crosswin = {}
    for i in range(1, len(parts), 2):
        a = int(parts[i], 16); body = parts[i+1]
        intra = set(); xw = []
        for m in re.finditer(r'CALL[_a-z]*\s+\$([0-9A-Fa-f]{4})', body):
            t = int(m.group(1), 16)
            if t in subset and t != a:
                intra.add(t)
            elif base <= t < base + 0x2000:
                pass                                  # own window, not a sub head (mid-sub / data)
            elif 0xC000 <= t <= 0xFFFF:
                pass                                  # fixed region -> already resolves
            else:
                xw.append(t)                          # OTHER paged window -> co-resident assumption
        calls[a] = intra
        if xw: crosswin[a] = xw
    # leaves-first topo
    order, placed = [], set()
    while len(order) < len(subs):
        prog = False
        for a in subs:
            if a in placed: continue
            if calls[a] <= placed:
                order.append(a); placed.add(a); prog = True
        if not prog:
            rem = sorted((a for a in subs if a not in placed), key=lambda a: len(calls[a]-placed))
            order.append(rem[0]); placed.add(rem[0])
    named = sum(1 for a in subs if a in labs)
    print(f"bank {bank}: {len(subs)} subs ({named} named, {len(subs)-named} anon), base ${base:04X}")
    print(f"\n=== CO-RESIDENT gap: CALL_abs leaving own window (need coresident hint if unresolved) ===")
    if not crosswin:
        print("  NONE -- every call is intra-bank or fixed-region. Walk is self-contained. OK")
    else:
        wins = {}
        for a, ts in crosswin.items():
            for t in ts:
                w = '$8000-lib' if t < 0xA000 else '$A000-app'
                wins.setdefault(w, set()).add(t)
        for w, ts in wins.items():
            print(f"  {w}: {len(ts)} distinct targets e.g. " + " ".join(f"${t:04X}" for t in sorted(ts)[:8]))
        print("  -> add coresident_%d = [<partner bank>] in games.toml once the partner is identified" % bank)
    print(f"\n=== LEAVES-FIRST ORDER ({len(order)} subs) ===")
    for i, a in enumerate(order):
        c = sorted(calls[a]); tag = 'LEAF' if not c else f'calls {len(c)}: ' + ' '.join(f'${t:04X}' for t in c[:6]) + ('...' if len(c)>6 else '')
        nm = labs.get(a, '-')
        print(f"  {i+1:>3}. ${a:04X} [{nm:>22}] {tag}")

if __name__ == "__main__":
    main()
