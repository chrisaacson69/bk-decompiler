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

### Prefecture RAM record (`$733A`, 24 bytes) — econ fields un-genericized by the town commands (bank 5)
Buy/sell caps prove the WORD econ fields (now in the decompiler schema, so they annotate `->gold` etc.):
**`+6` = Gold** (cap `0x270F`=9999, manual Max ✓) · **`+8` = Food** (cap 9999) · **`+12` = Metal** (cap
`0x03E7`=999, manual Max ✓). Byte fields from the same commands: `+14` = Rate/market factor (price =
`(+14+50)·qty/100`), `+18` = Support (incite drains it; `<100` gate), `+19`/`+20` = support/development
values (Train raises `+20`). `+10` (Fur?) and the Heroes/Men/Arms/People bytes still pending later commands.

### Character ext record (bank-27 `$8004`, stride 24) — the MORAL triad
`+0..` NUL-terminated name · **moral stat block at `+20/+21/+22`**. Accessed as `get_char_stat(rec, idx)` /
`officer_stat(rec, idx)` (idx 0/1/2). **DEFINITIVELY PINNED 2026-07-01** by bank 0 `draw_stat_labels` ($8428)
+ `create_player_officer` ($847C): the game-creation screen draws each `get_char_stat(rec,idx)` next to an
explicit label string. Corrects the earlier battle-role guess (which had these as Str/Dex/Wis):
- **`+20` (idx0) = Integrity** — the recruitment gate ("low → hard to recruit high-integrity chars").
- **`+21` (idx1) = Mercy** — CONFIRMED by two oracles: bank 8 `ai_make_weapons` solicits Gold when
  `get_char_stat(leader,1) < 50`, and the manual says high-Mercy rulers yield less to Solicit.
- **`+22` (idx2) = Courage** — CONFIRMED by two oracles: the battle duel-gate `roll_percent(officer_stat(x,2))`
  matches the manual's "high courage accepts a duel" (was mis-read as Strength).

This moral triad (Integrity/Mercy/Courage) is the **compatibility engine** — recruiting/loyalty is fast when a
target's triad is close to (but ≤) the recruiter's. `+19` = `$80`/`$C0` flag; `+23` = small field (loyalty/age?).
The **ability triad** (Strength/Dexterity/Wisdom) lives in the RAM record `+7/+8/+9` (below), NOT here.

### Character RAM record byte fields (`$6005`, 18 bytes — un-genericized by the battle walk)
Roles now grounded in usage across banks 2/9/10/11 (byte fields stay raw in the decompiler by convention;
documented here):
| off | field | evidence |
|---|---|---|
| `+3` | linked char-id / roster link | `(byte+3)*18 + $6005` reindex; player-slot match |
| `+4` | serves/parent index + deploy flags (hi nibble) | insert sets `+4 = container idx`; `& 240` = deployed |
| **`+5`** | **Body** (stamina, Max 100) | PINNED by bank 0 `create_player_officer` (drawn under the "Body" label); drained by combat, `<40`→replenish/rest, `+5/month`. (Earlier "battle troops" reading corrected.) |
| **`+7/+8/+9`** | **Strength / Dexterity / Wisdom** (ability triad) | PINNED 2026-07-01 by bank 0 `draw_stat_labels`+`create_player_officer`: `+7`=Strength(row16), `+8`=Dexterity(row18), `+9`=Wisdom(row20). NOT the moral triad. |
| **`+16`** | **Men** (officer soldiers, Max 100) | Hire/Give Men adjust it (`max_all_men` sets 100); `officer_rating = +5/5 + +16`; capture drains it |
| `+17` | flags / **Position** | bit7 captured/active; bits0-5 = position (3/6/7 = player-controlled) |

**⚠ Stat-offset correction (2026-07-01, bank-0 pin):** the ability triad is the RAM `+7/+8/+9`
(Strength/Dexterity/Wisdom); the moral triad Integrity/Mercy/Courage is `get_char_stat(rec,0/1/2)` = ext
record `+20/+21/+22`. The battle-walk had transiently swapped these (calling ext `+20/21/22` = Dex/Wis/Str).
`officer_rating = (+5 Body)/5 + (+16 Men)` — so combat "strength" mixes Body-stamina and Men, not the Strength stat.

### RAM record WORD fields (in `koeivm/vm_decompile.py`, generic-honest until specifics)
`+0`(raw) / `+2` `next2` / `+4` `next4` — the three intrusive list-links; low byte `+4` = the container
index `(ptr-733A)/24`. `+17` (byte) = flags (bit7 active, bits0-5 position/type). `+22` = `subordinate`
ptr. A prefecture's +0/+2/+4 are heads of officer-lists (chars in that prefecture, split by status);
see `rebuild_officer_lists $D7EB`, `list_relink_u<X>_i<Y>`, `list_prepend_i<N>`.

**Stat block RESOLVED:** the offset→name map was pinned by bank 0's `draw_stat_labels`/`create_player_officer`
(the new-game creation screen, not `View`). Ability triad = RAM `+7/8/9` (Str/Dex/Wis); moral triad =
`get_char_stat(rec,0/1/2)` = ext `+20/21/22` (Integrity/Mercy/Courage); `+5` = Body. All manual-consistent.

## Next (data-walk, later)
Map these fields to record **byte offsets**: find the officer-array and prefecture-array base addresses
(RAM/SRAM) from the code, then decode the per-record layout — cross-checking field order against NA2's
`RECORD_SCHEMAS.md` structure while substituting BK's stat set. The manual fixes *what* each field is;
the code fixes *where*.
