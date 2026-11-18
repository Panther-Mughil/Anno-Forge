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
- `2001202261`–`2001202265` — normal restore (New World, Old World, Enbesa,
  Arctic, Sunken Treasures), gated off in creative
- `2001202266`–`2001202270` — creative restore, gated on `ConditionIsCreativeMode`;
  unlocks all items directly because creative has no progression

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
