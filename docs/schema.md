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

## Officer RAM record — WORD fields (code-walk verified, wired into the decompiler)

The officer record (`$733A`, 49 × 24 bytes) word-pointer layout, from the bank-30/16 walk. These are
now in the BK decompiler schema (`koeivm/vm_decompile.py` `BK_OFFICER_FIELDS`) so records annotate with
BK names, **not** NA1's leaked econ names (`+2 "debt"`, `+4 "town"`, `+22 "arms"` were all wrong):

| off | field | role |
|---|---|---|
| +0 | (raw `next0`) | intrusive list next-ptr / list-A head (left raw — overlaps econ `gold` on non-officer records) |
| +2 | `next2` | intrusive list next-ptr / list-B head |
| +4 | `next4` (word) **and** serves-idx (byte) | list-C link; low byte +4 = liege/serves officer-index `(ptr-733A)/24` |
| +17 | (byte) flags | bit7 = active/recruited; bits0-5 = position/type (3 = a role; rebuild_officer_lists splits by `&160`) |
| +22 | `subordinate` | subordinate/follower list head (walked in reorg_officer_subs, count_officers_in_city) |

Officers live in **three intrusive singly-linked lists** (heads at a container's +0/+2/+4), categorized by
the +17 status flags — see `rebuild_officer_lists $D7EB`, `list_relink_u<X>_i<Y>`, `list_prepend_i<N>`.
The **byte stats** (+5, +13, +16 … = Strength/Dexterity/Wisdom/Men/etc. per the manual table above) stay
raw pending the formal data-walk that maps each byte offset to its manual-named attribute.

## Next (data-walk, later)
Map these fields to record **byte offsets**: find the officer-array and prefecture-array base addresses
(RAM/SRAM) from the code, then decode the per-record layout — cross-checking field order against NA2's
`RECORD_SCHEMAS.md` structure while substituting BK's stat set. The manual fixes *what* each field is;
the code fixes *where*.
