#!/usr/bin/env python3
"""
native_floor.py - BK fixed-bank NATIVE-6502 floor: complete enumeration + canonical naming vs NA2.

BK (Bandit Kings of Ancient China) retarget of na2-decompiler/tools/native_floor.py (reuse > rebuild).
The fixed engine bank is the last 16K ($C000-$FFFF = MMC5 banks 30+31); it holds firmware -> BIOS
syscalls -> kernel helpers -> the bytecode VM -> the (hardware-backed) ALU. BK is NA2's byte-for-byte
MMC5 TWIN (same ROM shape, same $FFF8 private-vector syscall), so **NA2 is the oracle** -- shared subs
inherit NA2's canonical names by relocation-invariant signature match, and the residue (<.70) is a
placeholder for a human read.

BK specifics (all in koei-nes/games.toml [bk]; see docs/00-recon.md):
  - vm_entry stub = `20 2a e4` (JSR $E42A);  dispatcher $E46E (= entry+0x44);  handler tables $EC3F/$ED3F
  - PRIVATE syscall vector $FFF8 -> $F8ED (NA2's mechanism, NOT rot3k2's $FFDE); table $F917 = 32 RAW
    2-byte address entries; HW IRQ/BRK ($FFD6) = bare RTI. Because dispatch does jmp($0068) after the
    table lookup, reach can't follow it -> seed the syscall handler targets directly (like NA2).
  - ext-op ($B7 32-bit ALU) sub-dispatcher $EE71; table $EE8C = 48 entries (id0 = unused $0000 slot);
    handler does lda $EE8C,x / jmp($00) -> indirect, so seed those targets directly too.
  - the fixed bank INTERLEAVES bytecode subs with native code -> classify per-address with is_bytecode_stub.

Usage:
  py -3 native_floor.py            # ranked match table + completeness summary
  py -3 native_floor.py --toml     # emit the native label block (canonical names)
"""
import sys, difflib
from collections import Counter, deque
from pathlib import Path
# reuse the proven primitives from the ROTK1 toolbox (sibling repo); koei-nes graduation candidates.
sys.path.insert(0, r"C:\Users\Chris.Isaacson\ro3k-decompiler\tools")
import handler_match as H   # bank15(), signature(), load_names(), syscall_targets()
import disasm6502 as D      # OPS / MODE_LEN / addressing-mode consts (koei-nes/tools, on path via H)

BK_ROM   = r"C:\Users\Chris.Isaacson\bk-decompiler\Bandit Kings of Ancient China (USA).nes"
BK_TOML  = r"C:\Users\Chris.Isaacson\bk-decompiler\mesen-labels.toml"
# Oracle = NA2 (BK's MMC5 twin; fully named, CPU-addr-keyed fixed region -- it already absorbed NA1's
# engine names AND carries the MMC5-specific helpers -- banking, hw-mul, VM<->native ABI -- BK shares).
NA2_ROM  = r"C:\Users\Chris.Isaacson\na2-decompiler\Nobunaga's Ambition II (USA).nes"
NA2_TOML = r"C:\Users\Chris.Isaacson\na2-decompiler\mesen-labels.toml"
NA2_STUB = bytes([0x20, 0x14, 0xE4])             # NA2 vm_entry stub (to exclude NA2 bytecode subs from the oracle)

VM_STUB = bytes([0x20, 0x2A, 0xE4])              # BK vm_entry stub; a bytecode sub begins with this
SYSCALL_TABLE, SYSCALL_N, SYSCALL_ENC = 0xF917, 32, "addr"   # raw 2-byte address entries (id0=reset $F500)
HANDLER_LO, HANDLER_HI = 0xEC3F, 0xED3F          # VM opcode-handler address tables (256 entries)
EXTOP_TABLE, EXTOP_N = 0xEE8C, 48                # ext-op (32-bit ALU) handler table; id0 = unused $0000 slot
VM_SEEDS = {0xE42A, 0xE46E}                      # vm_entry, dispatcher

def is_bytecode_stub(buf, addr):
    o = addr - 0xC000
    return 0 <= o <= 0x4000 - 3 and buf[o:o+3] == VM_STUB

def jsr_targets(buf):
    c = Counter()
    for i in range(0x4000 - 2):
        if buf[i] == 0x20:
            t = buf[i+1] | buf[i+2] << 8
            if 0xC000 <= t <= 0xFFFF:
                c[t] += 1
    return c

def syscall_handlers(buf):
    return H.syscall_targets(buf, SYSCALL_TABLE, SYSCALL_N, SYSCALL_ENC)

def extop_handlers(buf):
    off = EXTOP_TABLE - 0xC000
    out = set()
    for k in range(EXTOP_N):
        a = buf[off+2*k] | buf[off+2*k+1] << 8
        if 0xC000 <= a <= 0xFFFF:                # skip the id0 $0000 unused slot
            out.add(a)
    return out

def vm_op_handlers(buf):
    """219 VM opcode handlers reached via JMP($00) after a table lookup -- a JSR census can't see
    them, so seed straight from the handler tables for complete native coverage."""
    lo, hi = HANDLER_LO - 0xC000, HANDLER_HI - 0xC000
    return set(buf[lo+i] | buf[hi+i] << 8 for i in range(256))

def vectors(buf):
    return {  # NMI/RESET/IRQ at $FFFA  +  the PRIVATE syscall pseudo-vector at $FFF8 (like NA2)
        buf[0x3FFA] | buf[0x3FFB] << 8: "nmi_handler",
        buf[0x3FFC] | buf[0x3FFD] << 8: "reset_handler",
        buf[0x3FFE] | buf[0x3FFF] << 8: "irq_brk_handler",
        buf[0x3FF8] | buf[0x3FF9] << 8: "syscall_dispatch_priv",   # ($FFF8) = $F8ED
    }

def reach_from(buf, seeds):
    """Recursive-descent reachable native subs from seed entries: follow JSR/JMP-abs/branches; stop a
    block at rts/rti/indirect-jmp/data/bytecode-stub. Following real control flow (not a flat scan)
    avoids picking up in-bytecode-body `20 lo hi` data bytes as phantom subs."""
    subs = set(a for a in seeds if 0xC000 <= a <= 0xFFFF and not is_bytecode_stub(buf, a))
    seen, work = set(), deque(subs)
    while work:
        a = work.popleft()
        if a in seen or not (0xC000 <= a <= 0xFFFF):
            continue
        seen.add(a)
        i = a - 0xC000
        while 0 <= i < 0x4000:
            op = buf[i]
            if op not in D.OPS:
                break
            _mn, mode = D.OPS[op]; ln = 1 + D.MODE_LEN[mode]
            tgt = (buf[i+1] | buf[i+2] << 8) if ln == 3 else None
            if op == 0x20 and tgt is not None:
                if 0xC000 <= tgt <= 0xFFFF and not is_bytecode_stub(buf, tgt) and tgt not in subs:
                    subs.add(tgt); work.append(tgt)
            elif mode == D.REL:
                work.append((i + ln + ((buf[i+1] ^ 0x80) - 0x80) + 0xC000) & 0xFFFF)
            if op in (0x60, 0x40):
                break
            if op == 0x4C:
                if tgt is not None and 0xC000 <= tgt <= 0xFFFF and not is_bytecode_stub(buf, tgt):
                    work.append(tgt)
                break
            if op == 0x6C:
                break
            i += ln
    return subs

def native_subs(buf):
    """Complete native-sub set = recursive-descent reach UNION JSR-census, both filtered to exclude
    bytecode-sub starts (is_bytecode_stub) and DATA phantoms ($FF padding / strings)."""
    seeds = set(vectors(buf)) | set(syscall_handlers(buf)) | set(vm_op_handlers(buf)) | extop_handlers(buf) | VM_SEEDS
    jt = jsr_targets(buf)
    census = set(a for a in jt if not is_bytecode_stub(buf, a))
    subs = reach_from(buf, seeds | census)
    subs |= census
    def is_code(a):
        sig = H.signature(buf, a, cap=16)
        return sig and sig.count(".db") <= 0.4 * len(sig)
    subs = set(a for a in subs if not is_bytecode_stub(buf, a) and is_code(a))
    return sorted(subs), jt

def is_na2_stub(buf, a):
    o = a - 0xC000
    return 0 <= o <= 0x4000 - 3 and buf[o:o+3] == NA2_STUB

def na2_oracle():
    """NA2 fixed-region native subs as the naming oracle: every CPU-addr label in $C000-$FFFF that is
    NOT an NA2 bytecode stub and decodes as code, with its signature."""
    buf = H.bank15(NA2_ROM)
    names = H.load_names(NA2_TOML)
    sig = {}
    for a in names:
        if 0xC000 <= a <= 0xFFFF and not is_na2_stub(buf, a):
            s = H.signature(buf, a)
            if len(s) >= 3:
                sig[a] = s
    return buf, names, sig

def best_match(sig, na_sig):
    best_a, best = None, 0.0
    for na, ns in na_sig.items():
        sc = difflib.SequenceMatcher(None, sig, ns).ratio()
        if sc > best:
            best, best_a = sc, na
    return best_a, best

def analyze():
    bk = H.bank15(BK_ROM)
    subs, jt = native_subs(bk)
    _na, na_names, na_sig = na2_oracle()
    rows = []
    for a in subs:
        sig = H.signature(bk, a)
        if len(sig) < 3:
            rows.append((a, len(sig), None, 0.0, jt.get(a, 0))); continue
        na_a, sc = best_match(sig, na_sig)
        rows.append((a, len(sig), na_a, sc, jt.get(a, 0)))
    return rows, na_names

def main():
    rows, na_names = analyze()
    if "--toml" in sys.argv:
        print("# --- BK fixed-bank NATIVE floor (GENERATED by tools/native_floor.py; oracle = NA2) ---")
        print("# >=.90 inherit NA2 canonical name (relocated-identical); .70-.90 diverged (verify);")
        print("# <.70 BK-specific/reworked (read before naming). Sorted by address.")
        seen = {}
        for a, ln, na_a, sc, callers in sorted(rows):
            if ln < 3:
                continue
            nm = na_names.get(na_a) if na_a else None
            if sc >= 0.90 and nm:
                key = nm if nm not in seen else f"{nm}_{a:04x}"; seen[nm] = 1
                c = f"== NA2 {nm} (${na_a:04X}) score {sc:.2f} relocated-identical; {callers} callers"
            elif sc >= 0.70 and nm:
                key = nm if nm not in seen else f"{nm}_{a:04x}"; seen[nm] = 1
                c = f"~ NA2 {nm} (${na_a:04X}) score {sc:.2f} diverged (reloc); same function -- verify; {callers} callers"
            else:
                key = f"native_{a:04x}"; best = na_names.get(na_a, '-') if na_a else '-'
                c = f"BK-specific native (best NA2 {best} {sc:.2f}); {callers} callers -- READ before naming"
            print(f'"0x{a:04X}" = {{ name = "{key}", comment = "{c}" }}')
        return
    print(f"{'BKaddr':>7} {'len':>4} {'callers':>7} {'NA2':>6} {'score':>6}  verdict / inherited name")
    print("-" * 96)
    shared = near = spec = 0
    for a, ln, na_a, sc, callers in sorted(rows, key=lambda r: -r[3]):
        nm = na_names.get(na_a, f"sub_{na_a:04x}") if na_a else "-"
        if sc >= 0.90:   tag = "=="; shared += 1
        elif sc >= 0.70: tag = "~ "; near += 1
        else:            tag = "!!"; spec += 1
        na_s = f"${na_a:04x}" if na_a else "  -  "
        print(f"${a:04x} {ln:>4} {callers:>7} {na_s:>6} {sc:>6.2f}  {tag} {nm}")
    print("-" * 96)
    thunks = sum(1 for a, ln, *_ in rows if ln < 3)
    real_spec = spec - thunks
    total = len(rows)
    jsr_reached = sum(1 for a, *_ , c in rows if c > 0)
    print(f"BK fixed-bank native subs: {total} total ({jsr_reached} JSR-reached + vector/table/handler seeds)")
    print(f"  SHARED w/ NA2 (>=.90): {shared}   NEAR (.70-.90): {near}")
    print(f"  BK-SPECIFIC (<.70): {real_spec} real  +  {thunks} thunks/<3-op")
    print(f"  => named canonically (>=.70): {shared+near} / {total-thunks} fingerprintable native subs")

if __name__ == "__main__":
    main()
