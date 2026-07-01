# 05 — Events & lifecycle (the time engine)

`os_run_mode(1)` = bank 14 `advance_month` — everything that happens *between* player turns: the
economy ticks, people and officers move, officers age and change allegiance, calamities strike, and the
victory conditions are checked. Bank 14 (`$8000` engine) drives bank 15 (`$A000` calamities/events) as
its mutually-coresident partner.

## `advance_month` — the phases

Turn/scenario advance, then in order:

1. **`monthly_econ_phase`** — per prefecture: `collect_taxes` (Gold+Food income from Mercy/Support/
   development, gated at Support≥40), `decay_prefecture_stats`, `prefecture_supply_upkeep` (pay
   officers; `bandit_extort_gold`/`_food`; food relief), and officer aging (`+2`).
2. **`monthly_social_phase`** — `officer_movement_phase` (wander/join/become-prisoner via bank 15),
   desertion (`prefecture_desertion_check` → `officer_starve_desert`), defection (`officer_defect` on
   low loyalty), unrest (`check_prefecture_unrest`: Support<40 → incite or `prefecture_revolt`), and
   the omen/edict decay. Scenario-3 fires the Imperial-Edict check.
3. **`yearly_phase`** — `compute_national_power`, wanderer recruitment, healing, births.

Population and officers are recounted each turn by `rebuild_census` into `prefecture_officer_count`
(`$7AC6`), `prefecture_wanderer_count` (`$7AF7`), `prefecture_population` (`$7B28`), and
`migrate_officer`/`migrate_wanderer` move them between prefectures.

## Officer lifecycle

An officer's arc is entirely event-driven across banks 14/15:
- **spawn** — `spawn_new_lord` (a wanderer rises as an independent lord + seeds a prefecture),
  `place_spawned_officer`.
- **allegiance** — `officer_defect` (low loyalty → move to another lord), `wanderer_joins` (bank 15,
  a wanderer settles), `officer_becomes_prisoner`.
- **status** — `retire_or_promote_officer` (type 51/54/45 by stats), `reclassify_officer`,
  `sworn_brotherhood_event` (two 90+-loyalty officers become sworn brothers → `play_brotherhood_cutscene`).
- **death** — `check_officer_aging` (bank 15; prisoners age, may die past a threshold).

## Calamities & omens — bank 15

`run_calamity_events` (bank 14) fires the seasonal events by scenario via bank 15's
`select_affected_prefectures` (roll each of 49 with a terrain/turn-scaled filter) + an `apply_event_*`
effect. Decoding the referenced strings pins the flavor (e.g. `$BADF` = "This year's heavy snowfall has
blocked [roads]"), so the inferred names (`apply_event_blessing/famine/flood/plague`) can be sharpened
to the actual event text — a follow-up noted in [data-map.md](data-map.md). `generate_omen` sets the
`+21` portent flags; `bandit_raid_gold` and `distribute_food_relief` round out the random economy.

## Victory & defeat

- **Imperial Edict** — `check_imperial_edict`: a lord reaching Popularity ≥ 250 earns the Edict
  (`play_edict_cutscene`, `imperial_edict_event`) — the historical win.
- **Time limit** — `check_time_limit`: at `deadline_turn` (`mem_71F7`) the game ends
  (`draw_deadline_banner`, `reveal_all_prefectures` → `pending_event = 3`).
- **Elimination** — losing all 7 Good-Fellow player slots resets (`slots7231_all_empty`, [ch.02](02-control-flow.md)).
