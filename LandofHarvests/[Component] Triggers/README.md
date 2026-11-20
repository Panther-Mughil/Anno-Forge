# LoH_triggers — Land of Harvests' own content

This component owns **Land of Harvests' own assets only**. The vanilla New
World tier tabs are handled by `[Shared] Session Based Regions`; this component
must not touch vanilla assets.

## Triggers

Both content triggers are `Trigger` assets added as siblings of vanilla trigger
`130248`.

| GUID | Name | Session | Action |
|---|---|---|---|
| `2001202253` | Unlock Land of Harvests in Marudia | Marudia `2001202000` | `ActionExecuteScript` → `data/script/content_unlock_in_marudia.lua` |
| `2001202254` | Lock Land of Harvests in New World | New World `180025` | `ActionExecuteScript` → `data/script/content_lock_in_new_world.lua` |
| `2001202255` | Hide Session Based Regions in Marudia | Marudia `2001202000` | `ActionExecuteScript` → `data/script/sbr_restore.lua` |

`2001202255` is defined here, in Land of Harvests' own band. It runs the shared
restore script that ships in `[Shared] Session Based Regions`
(`session_based_regions`), which Land of Harvests declares in both
`ModDependencies` and `LoadAfterIds`; the dependency runs one way only.

All three use the same structure:

- `ConditionActiveSession` as the main condition;
- a 1 s `ConditionTimer` `ResetTrigger`, so the action re-fires;
- `AutoRegisterTrigger = 1`.

The action runs a Lua script because an already-registered trigger does not
re-apply a changed XML action in an existing save (the trigger record is
already "done"). Lua runs on every reset, so it works on old and new saves.

**The 83-GUID list is authoritative and lives in the two Lua files.** Add new
Land of Harvests content to both lists, keeping them identical.

## Files

- `data/config/export/main/asset/assets.xml` — `2001202255`, plus the includes.
- `data/panther/content_unlock_in_marudia.include.xml` — `2001202253`.
- `data/panther/content_lock_in_new_world.include.xml` — `2001202254`.
- `data/script/content_unlock_in_marudia.lua` — the unlock list.
- `data/script/content_lock_in_new_world.lua` — the lock list.
- `data/config/gui/texts_english.xml` — trigger display names.
