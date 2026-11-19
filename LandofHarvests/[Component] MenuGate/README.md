# LoH_menugate — generated component

This folder is generated. Do not hand-edit the XML or Lua.

- Generator: `Projects/SessionMenuGate/generate.py`
- Config: `Projects/SessionMenuGate/configs/loh-core.json`
- Items: `Projects/SessionMenuGate/configs/loh-core-items.json`
  (extracted from vanilla `assets.xml`)

Regenerate after changing the item list or the config:

```bash
cd /mnt/F/Anno-Modding/Projects/SessionMenuGate
python3 extract_tier_menu.py \
  /mnt/F/Anno-Modding/Extracted/vanilla/data/config/export/main/asset/assets.xml \
  25000035 25000193 25000194 5466 > configs/loh-core-items.json
python3 generate.py configs/loh-core.json
```

## What base does

110 GUIDs = the complete contents of the three New World tier tabs, in lock
order:

1. 99 leaves (buildings and production chains shown in the tabs)
2. 8 nested `ConstructionCategory` submenus
3. 3 tab categories: Jornaleros `25000193`, Obreros `25000194`,
   Artistas `5466`

The two street assets `101308`/`101309` are `keep_unlocked`: Streets Unified
removes them from the tier tabs and serves them from its own Streets tab
`2001202301`, which must stay visible in Marudia. The scripts force-unlock
them, which also clears any stale street lock saved by an older build.

While the active session is Marudia `2001202000`, every item is locked with
`ts.Unlock.SetRelockNet`. In every other session the game's own unlock triggers
are re-registered, so only progression-earned items come back.

Trigger GUIDs:

- `2001202260` — hide in Marudia (normal and creative)
- `2001202261`–`2001202265` — normal restore for the five named sessions (New
  World, Old World, Enbesa, Arctic, Sunken Treasures), gated off in creative.
  These are state conditions, so they also restore a save that loads directly
  into one of those sessions.
- `2001202266`–`2001202270` — creative restore for the same five sessions
- `2001202480` / `2001202481` — generic normal / creative restore: the vanilla
  `ConditionActiveSession` with `SessionBlacklist=1`, i.e. true in every session
  except Marudia. Covers modded sessions and direct loads, no session list.
- `2001202484` — locked `FeatureUnlock` flag for the base module's arrival cue
- `2001202485` / `2001202486` — settle triggers (normal / creative) for the
  arrival cue
- `2001202271` + `2001202272`–`2001202281`, `2001202482`/`2001202483`,
  `2001202487`–`2001202489` — the same five groups for the installed-mods module

Both restore paths run the same `<module>_restore.lua` and are idempotent
through `logs/menugate_<module>.restore`, so they cannot fight.

### Arrival cue

The generic restore trigger also schedules `ActionDelayedActions` with
`ExecutionDelay` 500. After the delay it unlocks the module's settle flag. The
matching settle trigger (`ConditionUnlocked`) runs the same restore script in
whatever session is active at that moment and locks the flag again. That makes
the arriving session win when the player switches within the delay, and the
self-lock makes the cue one-shot: it cannot loop. A delayed action cannot run
an `ActionExecuteScript` (the XSD rejects it), which is why the flag pair is
used.

## Modes

- **Normal saves:** hide in Marudia; outside it, re-register the game's own
  unlock triggers (progression decides).
- **Creative saves:** hide in Marudia; outside it, unlock every item directly.
  Vanilla progression triggers are gated off in creative, so re-registering
  them there does nothing.

## Modules

Base covers the base game only. Compatibility with other mods is added as
additional modules in `configs/loh-core.json` — each module gets its own
trigger pair and script files. Nothing in core needs to change.

## Land of Harvests content

The mod's own Uzhavar/Vanigar categories (`2001202150`, `2001202151`) are not
in this list. They are managed by `[Component] Triggers` (`content_unlock_in_marudia` and
`content_lock_in_new_world`), which unlock them in Marudia and lock them in the New World.
