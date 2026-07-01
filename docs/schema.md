# BK record schema — from the game manual (the schema oracle)

> Source of truth for what each **officer** and **prefecture** record field *means* — decoded from the
> official manual (`docs/manual/`, digitpress scan). The manual is the oracle for field semantics that
> code-reading alone can't recover (icon-only attributes, Max values, per-command effects). See
> [[feedback_manual_as_schema_oracle]]. **The engine transfers from NA2; the schema does NOT** — BK's
> stats are Bandit-Kings-specific (moral triad Integrity/Mercy/Courage; the Water Margin theme), unlike
> NA2's Politics/War/Charisma/Ambition. This doc is the front-load; mapping fields → record byte offsets
> is the later data-walk (needs the record base addresses from the code).

## Character / officer record

255 characters; all share the same attribute set, values differ (manual §IV, pp.12-15).

| field | max | meaning / command hooks |
|---|---|---|
| **Name** | — | predetermined nickname → **string bank 27** ("Evil Gao Qiu", "Tattooed Priest", …) |
| **Age** | — | +1 each January |
| **Position** | 0-31 | 32 social ranks → **string bank 24**. Good side: Bandit/Chieftain/Good Fellow. Bad: Official/Magistrate/Minister (Gao Qiu) |
| **Serves** | — | ruler/Hero id the character serves under |
| Steersman | flag | can steer a ship (predetermined) |
| Ship | flag | owns a ship (Battle/Travel map) |
| **Men** | 100 | soldiers under the character (Unit marker on Battle Map); Hire Men |
| **Body** | 100 | stamina; −per command, +5/month, Rest recovers; Body<10 → can't act, exhausted can't defend |
| **Strength** | 100 | physical; used in Service / Fight; Strength-Exp→+1 at 100 |
| **Dexterity** | 100 | manual dexterity + fighting; Hunt; Dex-Exp→+1 at 100 |
| **Wisdom** | 100 | intelligence; Solicit gold/metal, Move supplies, Ally; Wis-Exp→+1 at 100 |
| **Integrity** | 100 | moral fiber (predetermined); low → hard to recruit high-integrity chars; high → less Feast reaction |
| **Mercy** | 100 | sympathy (predetermined); like-Mercy chars recruit easier; high-Mercy ruler → less Solicit yield |
| **Courage** | 100 | bravery (predetermined); recruit braver chars; +Hunt gains; battle: high courage accepts a duel |
| **Popularity** | 999 | (rulers/Good Fellows) +12/mo if Support>40 else −12; reach 250 → Imperial Edict |
| **Loyalty** | ~100 | loyalty to Hero; low → refuse orders/desert; 95+ → can become Sworn Brother/Sister |
| Str/Dex/Wis Exp | — | experience counters; at 100 bump the stat, reset to 0 |

**Compatibility** = the Integrity/Mercy/Courage triad; recruiting/loyalty is fast when a target's triad
is close to (but ≤) the Good Fellow's. This triad is the recruitment/loyalty engine.

## Prefecture record

Shown on the Main Display (manual §IV, pp.15-17).

| field | max | meaning |
|---|---|---|
| Shipyard | flag | present → buy ships via Travel |
| Smithy | flag | present → buy weapons via Travel |
| **Gold** | 9999 | money; +Jan if Support>40 (scaled by Wealth/Support/Mercy); pays Bandit followers monthly |
| **Food** | 9999 | +yearly if Support>40; Hunt / Marketplace |
| **Metal** | 999 | make weapons (Make); Solicit |
| **Fur** | 999 | Hunt; buy/sell at Marketplace |
| **Rate** | 100 | market-price indicator (norm 50); high → Food/Fur/Arms/Ships/Men prices rise |
| **Heroes** | #castles×5 | heroes in the prefecture; Travel recruits |
| **Men** | #heroes×100 | total soldiers (Organize→Hire Men) |
| **Skill** | 100 | fighting ability of Men; Train |
| **Arms** | 100 | weapons the Men have; +archer volleys, −losses; Make/Travel |
| **People** | 35 | recruitable population; changes as people come/go |
| **Castles** | 7 | fortified castles/lairs; ×5 = max Heroes |
| **Support** | 100 | popular support; <40 → no taxes (no Gold/Food income) |

## Command taxonomy → string-bank map (manual §V, pp.20-21)

Main commands: **Fight** (War/Beasts) · **Service** (Flood/Farm/Build) · **Make** (Ships/Weapons) ·
**Move** (Hero/Supplies/To-Exile) · **Ally** (Treaty/Invite) · **Travel** (Return/Market/Downtown/
Smithy/Shipyard) · **Solicit** (Gold/Metal/Food) · **Hunt** (Fur/Food) · **Heroes** (Fur/Brother/Exile/
Promote/Orders) · **Organize** (Hire Men/Give Men/Ships) · **Give** (Citizens/Hero) · **View** (Home/
Hero/People/H.List/P.List/E.List/Other). Exile cmds: Flee/Recruit/Settle/Rest/View.

These map onto the pure-string front-load (`pure_strings.py`): bank 3 "Do which?" (command prompts),
bank 5 Market/Downtown/Smithy (Travel), bank 6 Food/Fur (Hunt/Give), bank 4 Invite-to-Lair/Heroes
(Ally/Heroes), bank 10 Attack (Fight), bank 13 event/battle messages, bank 24 Positions, bank 27 Names.
Each command → a bytecode `cmd_*` sub in an app bank; the string a sub references names it.

## Record arrays & layouts (code-walk + bank-27 data dump verified, 2026-07-01)

**⚠ Correction from the first pass:** the two RAM arrays were mislabeled. Verified by decoding the
bank-27 extended-record names (place names vs person names) + structure:

| RAM array | count × stride | identity | bank-27 ext table |
|---|---|---|---|
| **`$733A`** | 49 × 24 | **PREFECTURES** (map regions: "He Jian", "Da Ming", "Zhen Ding"…) | `$97EC` stride 27 |
| **`$6005`** | 255 × 18 | **CHARACTERS / officers** ("Evil Gao Qiu", "Welcome Rain"=Song Jiang…) | `$8004` stride 24 |

### Prefecture ext record (bank-27 `$97EC`, stride 27)
`+0..10` name · **`+11` = Castles** (Max 7 ✓) · `+12..17` other stats (pending) · **`+18..25` = adjacency
list** (neighbor prefecture indices, `$FF`-terminated) · `+26` = terrain/type. Accessors:
`load_prefecture_name`, `get_prefecture_castles`, `get_prefecture_adjacency`.

### Character ext record (bank-27 `$8004`, stride 24)
`+0..` NUL-terminated name · **stat block at `+20/+21/+22`** (`max_char_stat3`/`sum_char_stat3` use these).
Stat identity **inferred** from Water Margin archetypes (verify vs the officer-info display code):
**`+22` = Strength** (Li Kui=100, Lu Zhishen=88, Song Jiang=62), **`+21` = Wisdom** (Song Jiang=100,
Li Kui=24), `+20` = Dexterity? (81/59/63). `+19` = `$80`/`$C0` flag; `+23` = small field (loyalty/age?).

### RAM record WORD fields (in `koeivm/vm_decompile.py`, generic-honest until specifics)
`+0`(raw) / `+2` `next2` / `+4` `next4` — the three intrusive list-links; low byte `+4` = the container
index `(ptr-733A)/24`. `+17` (byte) = flags (bit7 active, bits0-5 position/type). `+22` = `subordinate`
ptr. A prefecture's +0/+2/+4 are heads of officer-lists (chars in that prefecture, split by status);
see `rebuild_officer_lists $D7EB`, `list_relink_u<X>_i<Y>`, `list_prepend_i<N>`.

**Still generic → next specific to chase:** the full character stat block and the exact `+20/+21/+22`
labels need the **officer-info display code** (the `View` command in an app bank) — it draws each stat
next to its label string, pinning the offset→name map directly.

## Next (data-walk, later)
Map these fields to record **byte offsets**: find the officer-array and prefecture-array base addresses
(RAM/SRAM) from the code, then decode the per-record layout — cross-checking field order against NA2's
`RECORD_SCHEMAS.md` structure while substituting BK's stat set. The manual fixes *what* each field is;
the code fixes *where*.
