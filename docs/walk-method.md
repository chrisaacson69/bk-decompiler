# The walk method

How BK went from a raw ROM to ~3356 named symbols across 20 bytecode banks + the native floor + the
sound engine, with zero placeholder names. The method is the family method (na1→ro3k→gk→na2→rot3k2),
sharpened here; the tools live in `tools/` and the shared engine in `../koei-nes`.

## The disciplines

- **Reuse > rebuild.** The VM transferred from NA2 with *zero* `koei-nes` code changes (a `[bk]`
  profile in `games.toml`). The native floor and the sound engine were cross-checked against the NA2
  twin (byte-identical signatures), not re-derived.
- **Leaves-first, strictly sequential (no agents).** Walk libraries before their callers so every
  `CALL` resolves to a name as you go: fixed region (31, 30) → app libs (16, 2) → leaf command/mode
  banks → dispatchers (9, 1). Same reason `os_main` became legible: callees named before callers.
- **Generic-first naming.** Name from offset-honest behavior first (`next2`, `list_relink_u0_i0`),
  specialize only when the evidence is in hand. This caught real errors that confident guessing would
  have baked in — the `$733A`/`$6005` array swap (prefectures vs characters) and the stat-triad
  correction (Body `+5`; Str/Dex/Wis `+7/8/9`; Integrity/Mercy/Courage = `get_char_stat 0/1/2`), both
  survived because only the specialized layer had to change.
- **Two-oracle grounding.** A field/role is confirmed when a data-dump value *and* a code-usage role
  agree (Courage gates duels; buy/sell caps match the manual Max), never on one alone.

## The co-resident mechanism

An `$8000`-lib bank and its `$A000` partner are paged in together, so one's `CALL_abs` lands in the
other's window. `walk_order.py`'s gap detector flags these; the partner is confirmed by a 32-bank
sub-entry scan and recorded as a `coresident_N` hint in `games.toml`. Four pairs drive BK: `8→1`
(strategic AI → engine), `2/10/11→9` (battle), `12↔13` (post-battle), `14↔15` (world events).

## The passes (in order)

1. **Recon** — header/mapper/vectors/VM fingerprint vs NA2; `[bk]` profile ([00](00-recon.md)).
2. **Native floor** — `native_floor.py`: relocation-invariant signature match vs NA2 names the fixed
   region (banks 30/31), 32/32 syscalls.
3. **String front-load** — `pure_strings.py` (1535 ASCII labels) so a sub that references `msg_recruit`
   *is* `cmd_recruit` when you reach it.
4. **Bytecode walk** — leaves-first per bank: `walk_order.py` → decompile → read → name → verify
   (0 anon, 0 dup) → commit. 988 subs, 20 banks.
5. **Data walk** — RAM globals from their walked roles, `ref_strings.py` (referenced-string resolver,
   +330 labels), structural ROM tables ([data-map.md](data-map.md)).
6. **Native in-bank pass** — reachability from real entries finds the one native routine (bank 28 sound
   engine), rejecting the data-that-disassembles-as-code false positives ([08](08-sound.md)).

## The tools

`walk_order.py` (leaves-first order + co-resident gap) · `bank_callgraph.py` (all 4 cross-bank call
types) · `pure_strings.py` / `ref_strings.py` (string oracles) · `dump_records.py` (record verifier) ·
`native_floor.py` (native floor + `reach_from`) · `koei_vm.py` (the shared disasm/decompile).
