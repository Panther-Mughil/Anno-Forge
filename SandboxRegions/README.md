# Sandbox Regions

Local-only testing mod for Anno 1800 GU18.4. It is not published and is not meant to be.

## What it does

It sets `Locked/DefaultLockedState` to `0` on the session assets of every region that a
normal (non-creative) save gates behind an expedition, so all of them are reachable from the
start of a new game. It exists so regions can be checked without switching to creative mode.

It adds no assets, no text and no triggers. It only changes eight flags, with `merge` so each
session keeps its `DLCDependency`.

## Sessions

| Session | GUID | Unlocked by this mod | Owned by |
|---|---|---|---|
| Old World | 180023 | no — starting session | vanilla |
| New World | 180025 | yes | vanilla |
| Enbesa | 112132 | yes | vanilla |
| Cape Trelawney | 110934 | yes | vanilla |
| The Arctic | 180045 | yes | vanilla |
| Horai / Asia | 133700000 | yes | New Horizons |
| Orient | 1404000000 | yes | Return to the Orient |
| Mayabeque | 1999003005 | yes | Colossus of the New World |
| Iximil | 2001204000 | yes | The Golden Fibre |
| Marudia | 2001202000 | no — already ships `DefaultLockedState` 0 | Land of Harvests |
| Kingsgrove | 2121100 | no — already ships `DefaultLockedState` 0 | Kingsgrove |

The map-mod sessions must be enabled in the mod browser for this mod to find them. If a map
mod is disabled, its ModOp matches nothing and the loader prints a `No matching node` warning;
that is expected and harmless.

## Loading order

`ModDependencies` and `LoadAfterIds` list the providers whose session assets this mod
patches: `NewHorizons` and its session component `new_horizons_session`,
`natoncy_return_to_the_orient`, `Taludas_NewWorldExpanded_Mayabeque`, and `iximil` (The
Golden Fibre). Land of Harvests and Kingsgrove are not listed because no ModOp targets their
sessions — they are already unlocked in their own files.

Because those five are hard dependencies, this mod will not load if one of them is disabled
in the mod browser. That is intentional: half the table would otherwise be silently missing.

## Retired mod.io mod

This replaces mod.io mod `4828468` `UNLOCK_ALL_REGIONS_MOD`. That mod is still installed and
still applies its own ModOps, which replace vanilla quest triggers and therefore conflict with
this one. **Disable it in the in-game mod browser.** It is not deleted here.

Two things were deliberately not carried over from it:

- **The quest-trigger rewrites** (replacing the New World expedition condition and actions, a
  quest pre-condition, and the Enbesa/Arctic discovery sub-triggers). They are not needed to
  open a session and they destroy vanilla quest wiring for every other mod.
- **`ActionLoadSession`.** No map mod uses it to make a session reachable; they rely on the
  session asset plus `WorldMap/ReleaseSessions`. It is not used here either.

## Not verified

The flags are the mechanism the map mods use themselves. Whether every session is enterable
on turn one has not been seen in game — that needs a launch.
