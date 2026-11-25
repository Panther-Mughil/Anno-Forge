# LoH_triggers — Marudia two-tier progression

This component owns Land of Harvests' progression triggers only. It does not
touch the map, icons, fertilities, SBR, or any other component, and it has no
Lua.

The schedule mirrors Enbesa's two-tier progression: Uzhavar `2001202021`
follows the vanilla Shepherds thresholds (1 / 50 / 150 / 300), and Vanigar
`2001202031` follows the vanilla Elders thresholds (1 / 300 / 600 / 1000).
The vanilla reference assets are `114331`–`114334` (Africa 1.0–1.3) and
`114336`–`114339` (Africa 2.0–2.3), all `Template` `Trigger`, all injected with
`ActionUnlockAsset`.

## GUID allocation

Band: `2001202250`–`2001202299` (Land of Harvests Triggers). Allocation:
`2001202283`–`2001202292`, above the retired MenuGate block
`2001202260`–`2001202281`. The old `2001202250`–`2001202258` identities are
not reused: a saved trigger instance is keyed by GUID and never updates from
edited XML (HARD-RULES #38), and `2253`/`2254`/`2255` were live until
2026-11-21, so those GUIDs exist in current saves.

| GUID | Name | Condition |
|---|---|---|
| `2001202292` | Marudia Koozh preview at 1 Uzhavar | `ConditionPlayerCounter` `2001202021` = 1 |
| `2001202283` | Marudia Uzhavar population 50 | `ConditionPlayerCounter` `2001202021` = 50 |
| `2001202291` | Marudia Uzhavar population 100 | `ConditionPlayerCounter` `2001202021` = 100 |
| `2001202284` | Marudia Uzhavar population 200 | `ConditionPlayerCounter` `2001202021` = 200 |
| `2001202285` | Marudia Uzhavar population 300 | `ConditionPlayerCounter` `2001202021` = 300 |
| `2001202286` | Marudia Vanigar entry | `ConditionPlayerCounter` `2001202031` = 1 |
| `2001202287` | Marudia Vanigar population 300 | `ConditionPlayerCounter` `2001202031` = 300 |
| `2001202288` | Marudia Vanigar population 600 | `ConditionPlayerCounter` `2001202031` = 600 |
| `2001202289` | Marudia Vanigar population 1000 | `ConditionPlayerCounter` `2001202031` = 1000 |
| `2001202290` | Marudia creative mode unlock | `ConditionActiveSession` `2001202000`, AND `ConditionIsCreativeMode` as a SubTrigger |

`ConditionPlayerCounter` uses `PlayerCounter` `PopulationByLevel`. The two
population levels exist only in Marudia, so the threshold triggers need no
session scope. `2001202292` is the Koozh grey preview only: it unlocks
nothing and fires in-session at 1 Uzhavar (after SBR's session-entry restore),
because the entry baseline (Uzhavar category, Sandhai, residence,
Small Godown, Marudia Timber chain `2001202171`) is SBR's `always_on_entry`
list.

## Schedule

Gate set (18 assets, all already carrying `<Locked>`): Uzhavar category
`2001202150`, Vanigar category `2001202151`, Sandhai `2001202102`, Uzhavar
Residence `2001202104`, Vanigar Residence `2001202106`, Therukoothu `2001202135`,
Small Godown `2001202136`, and chains `2001202160`–`2001202170`.

The Marudia Timber chain `2001202171` (with Marudia Timber Yard `2001202140` and
Marudia Lumberjack `2001202141`) is entry-baseline content: SBR owns its unlock,
so it is not part of the trigger gate set above.

| Trigger | Unlock | Unhide (grey preview) |
|---|---|---|
| `2001202292` Koozh preview at 1 Uzhavar | — | `2001202160` |
| `2001202283` Uzhavar 50 | `2001202160` | `2001202161` |
| `2001202291` Uzhavar 100 | `2001202161` | `2001202162` |
| `2001202284` Uzhavar 200 | `2001202162`, `2001202163` | `2001202135` |
| `2001202285` Uzhavar 300 | `2001202135`, `2001202106` | — |
| `2001202286` Vanigar entry | `2001202151`, `2001202164` | `2001202165` |
| `2001202287` Vanigar 300 | `2001202165` | `2001202166`, `2001202167` |
| `2001202288` Vanigar 600 | `2001202166`, `2001202167` | `2001202168`, `2001202169`, `2001202170` |
| `2001202289` Vanigar 1000 | `2001202168`, `2001202169`, `2001202170` | — |
| `2001202290` Creative (Marudia only) | all 18 gate-set assets | all 18 |

## Save compatibility

`2001202282`–`2001202285` existed in the first 2026-11-22 progression build and were edited in
place when the schedule changed. A save that registered them keeps the old actions: the engine
keys a saved trigger instance by GUID and never updates it from edited XML. Test the current
schedule on a **fresh save**. Before a public release, version the changed triggers with new
GUIDs; `2001202291` is the precedent.

The Koozh preview was moved from the retired `2001202282` (`ConditionAlwaysTrue`) to a new GUID,
`2001202292`, because `2001202282` existed in saves. A new trigger GUID works in an existing
save; the old `2001202282` instance stays retired and is never reused.

## Shape

Each trigger is an `addNextSibling` of vanilla trigger `130248` (intermediate
moderate 1.0) carrying a complete `<Asset>`: `Standard`, `Trigger`
(`TriggerCondition`, `TriggerActions`, `ResetTrigger`) and `TriggerSetup`.
`TriggerSetup` sets `AutoRegisterTrigger` to 1. `ResetTrigger` is the vanilla
one-shot shape, copied verbatim from vanilla `114332`:

```xml
<ResetTrigger>
    <IsBaseAutoCreateAsset>1</IsBaseAutoCreateAsset>
    <Values>
        <EmptyAutoCreateValue />
    </Values>
</ResetTrigger>
```

The creative trigger is a positive `ConditionIsCreativeMode` main condition
followed by `ActionUnlockAsset`, confirmed by vanilla creative trigger `11919`
(`intermediate moderate 5.0`), which uses the same combination and the same
one-shot reset.

## Dependency note

[Shared] Session Based Regions currently lists every gate-set asset in
Marudia's `content_items` and unlocks them all in `sbr_apply.lua` on session
entry. While that remains true, these progression triggers are additive to an
already-unlocked menu and no progression is visible. Progression becomes
visible when those assets stop being in SBR's `content_items` (or SBR stops
unlocking them). That change is outside this component.
