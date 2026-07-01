# 01 — Boot & dispatch (bank 31 OS bytecode — the ground layer)

First bytecode walk: the fixed bank's OS-kernel bytecode ($E000-$E4xx), walked **leaves-first,
sequentially** on top of the named native floor. 25 OS subs + 4 supporting natives named; verified by
re-decompile. This is the "ground layer" every app bank calls into.

## os_main — the top-level mode loop (`$E0E6`)

```
init_display();                 // clear palette, load nametable block from bank 23
os_run_mode(6);                 // -> bank 26 (title: "KOEI PRESENTS")
os_run_mode(4);                 // -> bank 0  (new game: "Begin a New Game")
loop:
  play_music_for_71F6();
  os_run_mode(1);               // -> bank 14
  os_run_mode(0);               // -> bank 1
  if (slots7231_all_empty()) { mem_71FA = 0; restart; }   // all 7 Good-Fellow slots gone -> reset
  os_run_mode(3);               // -> bank 0
  ...                           // driven by mem_71FA (mode result) / mem_71FD
```

## os_run_mode (`$E03B`) — the mode → $8000-lib-bank dispatcher

`os_run_mode(mode)` stores `mode` in `mem_799C` and invokes an `$8000` library bank via
`syscall call_banked_routine` (id2). The mode→bank map (and, cross-referenced with the string
front-load, each bank's role):

| mode | bankval | bank | role (from strings + flow) |
|---|---|---|---|
| 0 | 225 | **1** | (mode-0 handler) |
| 1 | 238 | **14** | (mode-1 handler) |
| 2 | 233 | **9** | (mode-2 handler) |
| 3,4 | 224 | **0** | new-game / main ("Begin a New Game") |
| 5 | 236 | **12** | (mode-5 handler) |
| 6 | 250 | **26** | title screen ("KOEI PRESENTS / A KOU SHIBUSAWA PRO") |

So the six `banks_at_8000 = {0,1,9,12,14,26}` are exactly the six mode handlers — the app-bank walk
starts with a known role per bank.

## OS utility library (the reusable primitives)

Math (word + byte variants), reached by every game-logic bank:
- `muldiv $E13F` (a·b/c, 32-bit) · `ratio_percent $E1A3` (a·100/(a+b), clamp 1-99; the odds function)
  · `blend_pct_clamped100 $E1CC` (4-arg weighted %, verify) · `rand_mod $E216` (rng % n)
- clamp/saturate: `add_word_clamped $E163` / `add_byte_clamped $E229` (+, min-clamp) ·
  `sub_word_saturating $E175` / `sub_byte_saturating $E242` (−, floor 0) ·
  `subtract_pct_word $E18A` / `subtract_pct_byte $E25A` (remove n%)

Memory / string: `memmove $E2CD` (overlap-safe) · `mem_equal $E30E` · `atoi $E331` · `swap_bytes $E397`

Display / audio: `init_display $E003` · `play_music_for_71F6 $E0B5` · `play_music_if_enabled $E28E` ·
`set_sound_param $E2A8` · `audio_reset $E2B5` · `audio_is_playing $E2C1` · `drive_sound_f4ba $E279`

State helpers: `slots7231_any_active $E082` / `slots7231_all_empty $E0A4` (the 7 Good-Fellow player slots).

## Finding — native-floor gap: bytecode-only natives

`min16 $F2A5`, `max16 $F2A9`, `memcpy_banked $F2DC`, `nop_ret $F2A4` are native subs the OS bytecode
CALLs, but the native-floor pass (`native_floor.py`) missed them: its enumeration seeds from vectors +
handler tables + a **native JSR** census, and these are reached **only** via bytecode `CALL_abs`. Named
them here as the walk surfaced them. Improvement candidate: seed `native_floor` from bytecode CALL_abs
targets too, to close the gap family-wide.
