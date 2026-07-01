#!/usr/bin/env python3
"""dump_records.py - decode BK's bank-27 extended-record tables (the record-schema ground truth).

Bank 27 holds two fixed-stride extended-record tables the code reads via memcpy_banked (mapped at the
$8000 window). Decoding them (names + raw bytes) is how we verify record identity + field offsets against
the manual (docs/schema.md). It's what caught the prefecture<->character array swap.

  py -3 dump_records.py char    # $8004 stride 24 = CHARACTERS (255): name + stats (+20/+21/+22)
  py -3 dump_records.py pref    # $97EC stride 27 = PREFECTURES (49): name + castles(+11) + adjacency(+18)
"""
import sys
from pathlib import Path
ROM = Path(r"C:\Users\Chris.Isaacson\bk-decompiler\Bandit Kings of Ancient China (USA).nes").read_bytes()
INES = 16
BANK27 = INES + 27 * 0x2000

TABLES = {  # name -> (cpu_base, stride, count)
    "char": (0x8004, 24, 255),
    "pref": (0x97EC, 27, 49),
}

def main():
    which = sys.argv[1] if len(sys.argv) > 1 else "char"
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 14
    base_cpu, stride, count = TABLES[which]
    base = BANK27 + (base_cpu - 0x8000)          # bank 27 maps at the $8000 window
    print(f"bank-27 {which} records: base ${base_cpu:04X}, stride {stride}, count {count}")
    for i in range(min(n, count)):
        r = ROM[base + i*stride: base + i*stride + stride]
        name = ""
        j = 0
        while j < stride and 32 <= r[j] < 127:
            name += chr(r[j]); j += 1
        tail = " ".join(f"{c:3d}" for c in r[j:])
        print(f"{i:>3} '{name}'  | [{j}..]: {tail}")

if __name__ == "__main__":
    main()
