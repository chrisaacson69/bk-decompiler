# 00 — First-contact recon (2026-07-01)

Bandit Kings of Ancient China (USA), KOEI NES **game 6** — the next target after the five decompiled
(ro3k / na1 / gk / na2 / rot3k2). The goal of recon is to **classify the architecture before choosing
a method** — and the answer is decisive: BK is **NA2's MMC5 twin**, the closest sibling in the family
so far, so the whole NA2/rot3k2 MMC5 toolchain (8K banks, `$A000` bytecode window, `data_xref`,
fake-BRK syscall) is the template to **reuse, not rebuild**.

## iNES / NES 2.0 header

`4e 45 53 1a 10 10 52 08 00 00 77 00 00 00 00 01`

| byte | value | meaning |
|---|---|---|
| 4 | `0x10` | PRG-ROM = 16 × 16K = **256 KB** |
| 5 | `0x10` | CHR-ROM = 16 × 8K = **128 KB** (== NA2; rot3k2 had 256K) |
| 6 | `0x52` | battery (bit1), mapper low nibble = `5` |
| 7 | `0x08` | bits 2–3 = `10` ⇒ **NES 2.0**; mapper high nibble = `0` |

⇒ **mapper 5 = MMC5.** File size **393232 B** = 16 (header) + 256K PRG + 128K CHR — **byte-for-byte the
same shape as NA2**. Not a format break: same mapper as NA2 (game 4) and rot3k2 (game 5); ROTK1/GK were
MMC1.

## Vectors & boot

Fixed region = last 8K (MMC5 bank 31) at `$E000-$FFFF`; bank 30 at `$C000` is effectively a second
fixed bank (together = last 16K at `$C000-$FFFF`).

- **RESET = `$F500`** (identical to NA2/rot3k2) → `SEI/CLD`, PPU off (`$2000`/`$2001`=0), `LDX #$FD/TXS`,
  double-vblank warmup (0x0F iterations), then an init `JSR` chain (`$F53D $F578 $F581 $F590 $F5B2
  $F5CB $F605 …`).
- **NMI = `$F641`** — **byte-identical to NA2's `$F641`** (rot3k2 was `$F671`); **IRQ/BRK = `$FFD6`
  = bare `RTI`** (`40`) — HW IRQ ignored, timing driven off NMI, like NA2/rot3k2.
- `$E000` = `JMP $E0E6`; **OS main = `$E0E6`** opens with `20 2a e4` (`jsr vm_entry`) → OS main is
  itself bytecode (cf. NA2 `$E10C`, rot3k2 `$E0EA`).

## Bytecode VM fingerprint (the crown jewel transfers)

- **`vm_entry = $E42A`**: `PLA→$08/$09`, `PLA→$00/$01` (pull the inline-operand return pointer),
  compute `($02)−9 → $0C/$0D`, copy the 8-byte frame `$00–$07` to `($0C),Y` (`ldy #$07 … lda $0000,y /
  sta ($0c),y / dey / bpl`) — the family signature. VM regs `vm_sp=$02 / vm_fp=$04 / vm_ip=$06`.
- **`vm_dispatch = $E46E` = `vm_entry + 0x44`** (family-invariant offset holds): `LDA ($06),Y`,
  16-bit IP increment, `TAX`, `LDA $EC3F,X / LDA $ED3F,X`, `JMP ($00)`.
- **`handler_lo = $EC3F`, `handler_hi = $ED3F`.**
- VM-entry stub bytes = **`20 2a e4`** (NA2 `20 14 e4`, rot3k2 `20 d1 e4`). The decompiler retargets
  on these alone.

## Syscall mechanism — NA2's fake-BRK, private vector (resolved, not deferred)

Unlike rot3k2 (where the syscall surfaced only in the OS walk), BK's is **NA2's mechanism verbatim**:

- **Private vector `$FFF8`** → `$F8ED`; invoked by `jmp ($FFF8)` at `$EE52` inside the fake-BRK
  helper. The real IRQ/BRK vector (`$FFFE` = `$FFD6`) is a **bare `RTI`** — the syscall path is
  decoupled from the HW vector (NA2 did this too; rot3k2 relocated the private vector to `$FFDE`).
- **Dispatch `$F8ED`**: save `A/X/Y`, clear `$66/$67`, push a fake return (`$F910`), read id from
  `$50`, `asl`, index **`syscall_table = $F917`** (raw 2-byte address entries; id0 = reset `$F500`),
  `jmp ($0068)`; central return at `$F911` (`pla/tay/pla/tax/pla/rti`).
- **Invoker `$EE3F`** (NA2 `$EE29` analog): 22-byte param copy from `($02)` to `$004E+`, push fake
  return `$EE55`, `php`, `jmp ($FFF8)`.

## Ext-op (`$B7`) — 32-bit-math postfix sub-machine

`handler[$B7] = $EE71` (`extop_dispatch`): fetch subcode from `ip ($06)`, `asl`, index
**`extop_table = $EE8C`** (2-byte entries), push fake return `$E46D` (→ dispatcher), `jmp ($00)`.

## Bank map (8K windows)

Per-bank scan of byte `+0` (window-JMP header) and `+3` (the `20 2a e4` stub):

- **Bytecode banks (stub present, 17):** 0,1,2,3,4,5,6,7,8,9,10,11,12,14,16,26, + fixed 31.
- **Window (from clean own-window JMP header):** `$8000`-linked **{0, 1, 9, 12, 14, 26}**;
  `$A000` app-logic **{2, 3, 4, 5, 6, 7, 8, 10, 11}**.
- **Banks 16, 31** start `JMP $E0E6` (→ fixed OS main) so the header can't place their window —
  resolve via the own-call `operand & 0x1FFF` pass (NA2/rot3k2 method) during the walk.
- **Semi-fixed shared lib:** bank **30** (`$C000-$DFFF`, `JMP $E0E6` header, no stub) — the bytecode
  + native helper band every bank calls (`banks_at_c000 = [30]`), like NA2/rot3k2.
- **Data/native (no stub):** 13, 15, 17, 18, 19, 20, 21, 22, 23, 24, 27, 28, 29; **bank 25 = all `$FF`
  padding**.

## Open items

1. ~~**Bank 16/31 windows**~~ — RESOLVED: bank 16 = `$A000` (own `$Axxx` CALLs, no `$8xxx`); bank 31
   = the fixed OS bank itself (subs at `$E0xx`). Default window map is correct as-is.
2. ~~**Cross-bank trampoline**~~ — RESOLVED: `call_in_bank = $C118` (== NA2 `$DCD1`); `bankcall_fn`
   wired in `games.toml [bk]`, so the decompiler renders `call_in_bank(window,bank,addr,args)` and
   auto-resolves targets as banks get walked.
3. ~~**`syscall_table` decode + names**~~ — RESOLVED in the native-floor pass: 32/32 ids named.
4. **Static ROM (banks 30+31) native floor** — DONE: 314 symbols, 0 placeholders (`docs/` + labels).
5. **128K CHR-ROM extraction** (nes-render; == NA2's, 8K CHR banks). *(pending)*
6. **Per-bank bytecode walk** — the remaining work: OS bytecode from `os_main $E0E6` (bank 31), then
   the app/lib banks (`$8000` {0,1,9,12,14,26} · `$A000` {2-8,10,11,16}), naming subs via `/label-walk`.
7. **Record/string schemas** — front-load per the data-labeling-earlier lesson; oracle = NA2 schema +
   the game manual (Water Margin officer roster). *(pending data-walk)*

Engine constants → `koei-nes/tools/games.toml` `[bk]`. Symbols → `mesen-labels.toml`.
