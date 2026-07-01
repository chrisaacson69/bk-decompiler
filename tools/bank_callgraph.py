#!/usr/bin/env python3
"""bank_callgraph.py - cross-bank call graph over ALL call-path types, to order the bytecode walk.

The KOEI VM crosses banks by several distinct mechanisms; a graph from only one is wrong. We capture:
  (1) call_in_bank(win, bankval, addr)      -- explicit trampoline ($C118); target bank = bankval&31
  (2) call_banked_routine (syscall id 2)    -- bank invocation (os_run_mode mode path)
  (3) direct co-resident CALL_abs           -- $A000 app -> $8000 lib (or vice-versa), same mapping
  (4) memcpy_banked(win, bankval, ...)      -- data-bank crossings (data-walk order, tracked separately)

For code-walk order we want a LEAVES-FIRST topological order: a bank that only calls the fixed region
(banks 30/31, already done) is a leaf; walk it before banks that depend on it.
Usage: py -3 bank_callgraph.py            # edges + in/out degree + leaves-first order
"""
import sys, re, subprocess
from pathlib import Path
sys.path.insert(0, r"C:\Users\Chris.Isaacson\koei-nes\tools")
import koei_vm as K

GAME = "bk"
cfg = K.game_cfg(GAME)
CODE_BANKS = cfg["code_banks"] + [30]          # bytecode banks incl. the fixed shared-lib bank 30
BANKS_8000 = set(cfg.get("banks_at_8000", []))
FIXED = {30, 31}
TMP = Path(r"C:\Users\CHRIS~1.ISA\AppData\Local\Temp")

def window(bank):
    if bank in BANKS_8000: return 0x8000
    if bank == 30: return 0xC000
    if bank == 31: return 0xE000
    return 0xA000

def decompile(bank):
    asm = TMP / f"cg_{bank}.asm"; c = TMP / f"cg_{bank}.c"
    subprocess.run(["py","-3","koei_vm.py","disasm",GAME,str(bank),str(asm)],
                   capture_output=True, text=True, cwd=r"C:\Users\Chris.Isaacson\koei-nes\tools")
    subprocess.run(["py","-3","koei_vm.py","decompile",GAME,str(bank),str(asm),str(c)],
                   capture_output=True, text=True, cwd=r"C:\Users\Chris.Isaacson\koei-nes\tools")
    return asm.read_text(encoding="utf-8", errors="replace"), c.read_text(encoding="utf-8", errors="replace")

def analyze():
    edges = {}                                  # (src,dst) -> {types}
    data_edges = {}                             # src -> set(data banks) via memcpy_banked
    for b in CODE_BANKS:
        asm, c = decompile(b)
        win = window(b)
        def add(dst, t):
            if dst == b: return
            edges.setdefault((b, dst), set()).add(t)
        # (1) call_in_bank(win, bankval, addr, ...)
        for m in re.finditer(r'call_in_bank\((\d+),\s*(\d+),\s*0x([0-9A-Fa-f]+)', c):
            add(int(m.group(2)) & 31, "trampoline")
        # (2) call_banked_routine: syscall id 2 -> syscall_invoke_struct(2, win, bankval)
        for m in re.finditer(r'syscall_invoke_struct\(2,\s*\d+,\s*(\d+)', c):
            add(int(m.group(1)) & 31, "banked_call")
        # also the named form if the decompiler emitted it
        for m in re.finditer(r'(?:syscall_call_banked_routine|call_banked_routine)\([^)]*?(\d+)\s*\)', c):
            pass  # bankval indirection ($070C[$52]) not statically resolvable here
        # (4) memcpy_banked(win, bankval, src, dst, len) -> data crossing
        for m in re.finditer(r'memcpy_banked\((\d+),\s*(\d+)', c):
            data_edges.setdefault(b, set()).add(int(m.group(2)) & 31)
        # (3) direct cross-window CALL_abs (co-resident lib / fixed region)
        for m in re.finditer(r'CALL[_a-z]*\s+\$([0-9A-Fa-f]{4})', asm):
            t = int(m.group(1), 16)
            if window_owner_range(win, t): continue     # intra-own-window -> not cross-bank
            if 0xC000 <= t <= 0xFFFF:
                add(30 if t < 0xE000 else 31, "coresident_fixed")
            elif 0x8000 <= t < 0xA000 and win != 0x8000:
                add("8000-lib", "coresident_8000")       # some $8000 lib (ambiguous which)
            elif 0xA000 <= t < 0xC000 and win != 0xA000:
                add("A000-app", "coresident_A000")
    return edges, data_edges

def window_owner_range(win, tgt):
    return win <= tgt < win + 0x2000

def main():
    edges, data_edges = analyze()
    # aggregate
    from collections import defaultdict
    out_deg = defaultdict(set); in_deg = defaultdict(set)
    print("=== cross-bank edges (src -> dst : types) ===")
    for (s, d), ts in sorted(edges.items(), key=lambda x: (str(x[0][0]), str(x[0][1]))):
        print(f"  bank {s:>2} -> {str(d):>10}   {','.join(sorted(ts))}")
        if isinstance(d, int):
            out_deg[s].add(d); in_deg[d].add(s)
    print("\n=== data crossings (memcpy_banked) ===")
    for s in sorted(data_edges):
        print(f"  bank {s:>2} loads data from banks {sorted(data_edges[s])}")
    print("\n=== per-bank degree (code edges to real banks only) ===")
    print(f"{'bank':>4} {'calls(out)':>28} {'called-by(in)':>20}")
    for b in CODE_BANKS:
        print(f"{b:>4}  {str(sorted(out_deg[b])):>28}  {str(sorted(in_deg[b])):>18}")
    # leaves-first topo (ignore fixed banks 30/31 as already-done sinks)
    nodes = [b for b in CODE_BANKS if b not in FIXED]
    dep = {b: (out_deg[b] - FIXED) for b in nodes}
    order, placed = [], set(FIXED)
    while len(order) < len(nodes):
        prog = False
        for b in nodes:
            if b in placed: continue
            if dep[b] <= placed:
                order.append(b); placed.add(b); prog = True
        if not prog:
            rem = sorted((b for b in nodes if b not in placed), key=lambda b: len(dep[b] - placed))
            order.append(rem[0]); placed.add(rem[0]); print(f"  (cycle-break: bank {rem[0]})")
    print("\n=== LEAVES-FIRST WALK ORDER (fixed 30/31 first, then) ===")
    print("  30 (static shared-lib, next) -> " + " -> ".join(str(b) for b in order))

if __name__ == "__main__":
    main()
