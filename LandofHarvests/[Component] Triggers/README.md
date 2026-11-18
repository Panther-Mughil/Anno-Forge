# LoH_triggers — Land of Harvests' own content

This component owns **Land of Harvests' own assets only**. The vanilla New
World tier tabs are handled by `[Component] MenuGate` (`LoH_menugate`); this
component must not touch vanilla assets.

## Triggers

Both are `Trigger` assets added as siblings of vanilla trigger `130248`.

| GUID | Name | Session | Action |
|---|---|---|---|
| `2001202250` | Unlock Land of Harvests in Marudia | Marudia `2001202000` | Unlock the Uzhavar/Vanigar categories, residences, marketplace and population levels |
| `2001202251` | Lock Land of Harvests in New World | New World `180025` | Lock the Uzhavar/Vanigar categories (`2001202150`, `2001202151`), their residences (`2001202102`, `2001202104`, `2001202106`) |

Both use the same structure:

- `ConditionEvent` → `SessionEnter` as the main condition, so they react to
  every session change;
- a `ConditionActiveSession` subtrigger, so the action only runs in the
  matching session;
- a base auto-create `ConditionAlwaysTrue` subtrigger, so they also run when a
  save loads directly into that session;
- a 1 s `ResetTrigger`, so they re-arm;
- `AutoRegisterTrigger = 1`.

Result: the Uzhavar/Vanigar tabs are available in Marudia and hidden in the
New World, in normal and creative saves alike.

## Files

- `data/config/export/main/asset/assets.xml` — includes the two trigger files.
- `data/panther/marudia_unlock.include.xml` — `2001202250`.
- `data/panther/nw_lock.include.xml` — `2001202251`.
- `data/config/gui/texts_english.xml` — trigger display names.

Superseded files (the old vanilla `marudia-lock` and `nw-unlock` triggers, and
the unused `creative-unlock`) were archived to
`Archives/LoH-triggers-legacy-2026-11-15/` on 2026-11-15.
