# LoH_triggers — Land of Harvests' own content

This component owns **Land of Harvests' own assets only**. The vanilla New
World tier tabs are handled by `[Component] MenuGate` (`LoH_menugate`); this
component must not touch vanilla assets.

## Triggers

Both are `Trigger` assets added as siblings of vanilla trigger `130248`.

| GUID | Name | Session | Action |
|---|---|---|---|
| `2001202253` | Unlock Land of Harvests in Marudia | Marudia `2001202000` | `ActionExecuteScript` → `data/script/loh_content_unlock.lua` |
| `2001202254` | Lock Land of Harvests in New World | New World `180025` | `ActionExecuteScript` → `data/script/loh_content_lock.lua` |

Both use the same structure:

- `ConditionActiveSession` as the main condition;
- a 1 s `ConditionTimer` `ResetTrigger`, so the action re-fires;
- `AutoRegisterTrigger = 1`.

The action runs a Lua script because an already-registered trigger does not
re-apply a changed XML action in an existing save (the trigger record is
already "done"). Lua runs on every reset, so it works on old and new saves.

**The 83-GUID list is authoritative and lives in the two Lua files.** Add new
Land of Harvests content to both lists, keeping them identical.

## Files

- `data/config/export/main/asset/assets.xml` — includes the trigger files.
- `data/panther/marudia_unlock.include.xml` — `2001202253`.
- `data/panther/nw_lock.include.xml` — `2001202254`.
- `data/script/loh_content_unlock.lua` — the unlock list.
- `data/script/loh_content_lock.lua` — the lock list.
- `data/panther/lo_h_trigger_debug.include.xml` — DEBUG observers
  `2001202290` / `2001202291`; remove with their scripts when the
  investigation ends.
- `data/config/gui/texts_english.xml` — trigger display names.
