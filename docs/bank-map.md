# 02 — Cross-bank call map & walk order

Built by `tools/bank_callgraph.py` over **all** cross-bank call-path types (a graph from only one is
wrong):

| # | mechanism | how it appears | edge |
|---|---|---|---|
| 1 | `call_in_bank $C118` trampoline | `call_in_bank(win, bankval, addr, …)` | src → bankval&31 @ addr |
| 2 | `call_banked_routine` (syscall id 2) | `syscall_invoke_struct(2, win, bankval)` | src → bankval&31 (bank invoke) |
| 3 | co-resident direct `CALL_abs` | `CALL_abs $8xxx` from an `$A000` bank (or `$Axxx` from `$8000`) | src → co-resident lib |
| 4 | `memcpy_banked $F2DC` | `memcpy_banked(win, bankval, …)` | src → data bank (data-walk order) |

## The shape

- **Fixed sinks:** bank **31** (OS, ✅ walked) and bank **30** (122-sub shared-lib bytecode) are called
  by (almost) everyone and call nothing outside the fixed region.
- **Two universal shared libraries** rise above the apps:
  - **bank 16** — called by **14** banks {0,1,2,3,4,5,6,7,8,9,10,11,12,14}; itself calls only bank 30.
    (Recon flagged it window-ambiguous; the graph says it's the app-tier shared library, `$A000`.)
  - **bank 2** — called by **8** banks {3,4,5,6,7,8,10,11}; calls only 16 + fixed.
- **Mode handlers** (`banks_at_8000` = the 6 `os_run_mode` targets): bank 0 (new-game), 1, 9, 12, 14, 26
  (title). Two dispatch downward:
  - **battle group:** **bank 9** (mode 2) → **10, 11** via `banked_call`; 10/11 also call an `$8000` lib
    co-resident (= bank 9). Mirrors the family battle split (engine + controller + duels).
  - **bank 1** → **7** via `banked_call`.
- **Data:** bank **27** (officer names) is loaded by nearly every bank; bank 0 also loads 19/23, bank 16
  loads 18/20, bank 11 loads 21/22 (graphics/records).

## Walk order (leaves-first — libs before apps, so app CALLs resolve to names as we go)

1. **bank 30** — finish the static ground layer (the fixed `$C000-$DFFF` shared-lib bytecode; 122 subs). ← NEXT
2. **bank 16** — the universal app-tier library (14 callers, → only fixed). Unlocks every app bank.
3. **bank 2** — secondary shared library (8 callers, → 16 + fixed).
4. **leaf mode/app banks** — call only {2,16,fixed}: 7 → then 3,4,5,6,8,10,12,14,26,0.
5. **dispatchers (roots) last:** bank **9** (battle → 10,11), then **10, 11**; bank **1** (→7).

Rationale: identical to why the bank-31 walk made `os_main` legible — by the time a caller is walked, its
callees are already named. The `$8000`-lib co-residence (which specific lib a bank's `CALL_abs $8xxx`
lands in) is resolved per-bank during the walk (battle group = co-resident bank 9; recorded as
`coresident_*` hints in `games.toml` as they're confirmed).

## Open
- Co-resident `$8000`/`$A000` edges are bank-ambiguous in the graph (marked `8000-lib`/`A000-app`);
  pin each to a specific bank during that bank's walk and add the `coresident_N` hint.
- `call_banked_routine` via the `$070C[$52]` ptr-table (registered-handler dispatch) isn't statically
  resolvable from one bank — surfaces when the registering code is walked.
