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

The normal restore paths run the same `<module>_restore.lua` and are idempotent
through `logs/menugate_<module>.restore`, so they cannot fight. The creative
script uses `logs/menugate_<module>.restore_creative`. Both markers are
stamped: a marker is honoured only if its signature (script ident + item count)
matches and it is younger than 6 hours (`marker_max_age_seconds`). A marker is
written only when every item succeeded, and one that cannot be deleted on hide
is overwritten with an invalid stamp.

### Arrival cue

The generic restore trigger also schedules `ActionDelayedActions` with
`ExecutionDelay` 500. After the delay it unlocks the module's settle flag. The
matching settle trigger (`ConditionUnlocked`) runs the same restore script in
whatever session is active at that moment and locks the flag again. That makes
the arriving session win when the player switches within the delay, and the
self-lock makes the cue one-shot: it cannot loop. A delayed action cannot run
an `ActionExecuteScript` (the XSD rejects it), which is why the flag pair is
used.

The settle triggers also carry `ConditionActiveSession` with
`SessionBlacklist=1` against Marudia, so a pending cue can never run a restore
script inside Marudia; it waits for the next session entry. Because the generic
trigger re-arms every 2 s, the cue still costs one flag unlock every 2 s;
the restore scripts themselves are no-ops once their marker exists.

## Runtime log

All six scripts append one line per state change to `logs/menugate.log`
(relative to the game's working directory, i.e. `/mnt/G/Games/Anno 1800/logs/`).
The logging block is emitted by `generate.py`, so regenerating never loses it.

```
2026-11-20 02:10:33 | menugate_base_restore | session=2001202000(Marudia) | branch=hide | via=hide | marker=absent | items=110 | ok=110 | failed=0
```

- `ident` — the script file that ran.
- `session` — active session GUID with its display name from the config's
  `known_sessions` map: `2001202000(Marudia)`, `133700000(Asia (New Horizons))`,
  or `<guid>(unknown)` for an unlisted GUID; plain `unknown` if the API call
  failed. Display names are log text only; they never change a branch, `via`,
  marker, item action, dedupe or rotation.
- `region` — present only for a session with a known region:
  `region=133700001(Region Asia)`, `region=1404000006(Region Orient)`.
- `branch` — `hide`, `restore`, `creative` or `settle`.
- `via` — inferred caller: `named` (configured show session), `generic` (any
  other session), `settle` (repeat after the restore marker exists), `hide`.
  `ActionExecuteScript` takes only `ScriptFileName`, so the trigger cannot pass
  a parameter; this is inference from session and marker state.
- `marker` — `absent` / `present`; `none` only on a creative hide line.
- `items` — gate list size; `ok` — **item** calls that succeeded (the two
  `keep_unlocked` street unlocks are not counted); `failed` — failed calls
  (items, streets, and marker write/remove failures), with up to five
  `fail=GUID:error` pairs then `...`.

`branch=settle` is the repeat path: no item action is taken (`ok=0`), because
the marker says the restore already ran. A `via=named` on a settle or generic
line is possible: the caller is inferred, never reported.

Bounded: at 256 KB `logs/menugate.log` rotates to `logs/menugate.prev.log`,
one backup kept (rename first; a failed rename never loses the log). An
identical ident+session+branch+marker+failed-count line is suppressed for 60 s
(dedup state in `logs/menugate.cursor`, rewritten through a temp file); with no
`os.time`, dedupe is skipped. Create `logs/menugate_debug.off` to silence it.
Every `io`/`os` call is evaluated inside `pcall(function() ... end)`, so a
missing table cannot break the gate.

After a bad run, send `logs/menugate.log`, `logs/menugate.prev.log` and
`mod-loader.log`.

## Test matrix

Enter each session once with a clean `logs/menugate_<module>.restore` and
`logs/menugate.cursor`, then read the first line written for it. Both modules
write the same fields; only `ident` differs.

| Session | GUID | Region | Expected log evidence |
|---|---|---|---|
| Marudia | `2001202000` | New World region `5000001` | `session=2001202000(Marudia)`, `branch=hide`, `via=hide` |
| New World | `180025` | — | `session=180025(New World)`, `branch=restore`, `via=named` |
| Old World | `180023` | — | `session=180023(Old World)`, `branch=restore`, `via=named` |
| Enbesa | `112132` | — | `session=112132(Enbesa)`, `branch=restore`, `via=named` |
| Arctic | `180045` | — | `session=180045(Arctic)`, `branch=restore`, `via=named` |
| Sunken Treasures | `110934` | — | `session=110934(Sunken Treasures)`, `branch=restore`, `via=named` |
| Asia (New Horizons) | `133700000` | `133700001` Region Asia | `session=133700000(Asia (New Horizons))`, `region=133700001(Region Asia)`, `branch=restore`, `via=generic` — never `via=named` |
| Orient (Return to the Orient) | `1404000000` | `1404000006` Region Orient | `session=1404000000(Orient (Return to the Orient))`, `region=1404000006(Region Orient)`, `branch=restore`, `via=generic` — never `via=named` |
| Any other GUID | e.g. `1999999999` | — | `session=1999999999(unknown)`, `branch=restore`, `via=generic` |

Creative saves log `branch=creative` instead of `branch=restore`; `via` is
unchanged. The first creative entry is the only one that unlocks; later
entries log `branch=settle` (`ok=0`) because the creative marker exists. A
`branch=settle` line may follow a normal restore ~500 ms later — that is the
arrival cue, not a second restore.

**New Horizons and Return to the Orient are recognised for logging and
verification only.** New Horizons adds session `Asia_session` / `133700000`
(`SessionModerateRandom`) in region `Region Asia` / `133700001` and hangs its
tabs on construction-menu node `Mod2` (menu `25000035`); Return to the Orient
adds session `Orient_Session` / `1404000000` (`SessionSouthAmerica`) in region
`Region Orient` / `1404000006` and uses node `Mod3` of the same menu. Their tabs
live in their own region menus, so they cannot surface in Marudia and Marudia's
tabs cannot surface there. Their `assets.xml` menu nodes are untouched, and
this component generates no trigger for either region: the generic
`ConditionActiveSession + SessionBlacklist` restore already covers both.

## Modes

- **Normal saves:** hide in Marudia; outside it, re-register the game's own
  unlock triggers (progression decides).
- **Creative saves:** hide in Marudia; outside it, unlock every item directly,
  once per visit (the creative marker makes the 2 s re-arm a no-op). Vanilla
  progression triggers are gated off in creative, so re-registering them there
  does nothing.

## Modules

Base covers the base game only. Compatibility with other mods is added as
additional modules in `configs/loh-core.json` — each module gets its own
trigger pair and script files. Nothing in core needs to change.

## Land of Harvests content

The mod's own Uzhavar/Vanigar categories (`2001202150`, `2001202151`) are not
in this list. They are managed by `[Component] Triggers` (`content_unlock_in_marudia` and
`content_lock_in_new_world`), which unlock them in Marudia and lock them in the New World.
