# Iximil — build ledger

Status: in progress. One line per batch. Update after every commit.

Legend: `[ ]` not started, `[~]` in progress, `[x]` done and gate-checked.

## Phase 0 — foundations

- [x] Design spec (`DESIGN.md`) committed.
- [x] Mechanics verified: tab nesting, third-tier clone, counters, SBR allocation,
  service needs.
- [x] Map pool counted: 25 settleable vanilla models, 4 expanded, 20 decorative.
- [x] Mod skeleton and six components built; gates exit 0.
- [x] Restore points: Anno-Forge `2077d6e`, root `5913224d`.
- [x] Completeness pass against New Horizons and Return to the Orient.
- [x] Add `[Component] Items` and `[Component] Expeditions`; declare Streets Unified and
  `LoadAfterIds` on LoH in the root manifest.
- [x] Offline map-authoring recipe confirmed: copy the 2560 shell, author `.a7tinfo`,
  pack with `Bin/fdb` and `Bin/rda-console`. No GUI.

## Phase 1 — map and session

- [x] `iximil.a7t` / `.a7te` / `.a7tinfo`, 20 elements including the start point, 2560x2560.
- [x] `[Map] Iximil` map template asset.
- [x] Session asset `SessionSouthAmerica`, `Region 5000001`, locked until discovery.
- [x] World map: release, session list, coop icons, keybinding, marker, six spline pairs.
- [x] Inbound travel ModOp to Marudia, additive and idempotent, with a per-mod
  dependency allowlist so the gate stays strict.
- [x] Travel times both ways.
- [x] Map checked offline: element count, positions /8, distinct models, pool fit,
  five fertility GUIDs per slot, compiled `.a7tinfo` matches the authored XML.

## Phase 2 — products, fertilities, lists

- [x] Ten products: Henequén Fibre, Sisal Rope, Hammock, Sisal Cloth, Tortillas, Manta,
  Lime, Copal Incense, Chicle Gum, Balché.
- [x] Thirteen products: the ten above plus Limestone `2001204060`, Beans `2001204061`
  and Squash `2001204062`.
- [x] Product descriptions in all 11 languages (English placeholder text).
- [x] Three fertilities: Henequén, Copal, Sapadilla, carried in the map slots like Marudia.
- [x] Product lists and trade/storage membership, rebuilt 2026-12-01 from the needs and
  thresholds.
- [x] Placeholder icons pointing at vanilla icon paths.

## Phase 3 — populations, needs, residences

- [x] Three `PopulationLevel7`: Milpero, Henequenero, Comerciante.
- [x] One `PopulationGroup7` for Iximil, bound to Colony01.
- [x] Three residences, 10/20/40, upgrade chain 1 -> 2 -> 3, tier 3 terminal.
- [x] Needs: 18 rows (6/2/1/9), 25 (10/4/2/9), 31 (13/6/3/9). Basic and lifestyle match
  vanilla; luxury is 2/4/6 by the owner's decision. Building rows are the Market and the
  services; lifestyle is imports.
- [x] Three workforce products in `WorkforceMenu (25000087)`.

## Phase 4 — buildings, chains, menus

- [x] Clones: Marketplace, Trade Union, Fire, Police, Chapel, Warehouse, Small Harbour
  set, Town Hall, Hospital, Ballcourt, Big Harbour set.
- [x] Twenty-four production buildings for twenty-one chains: farms, mills, workshops,
  quarry, kiln, the Bean and Squash farms, the seven import-fed factories (Honey,
  Chocolate, Atole, Coffee, Rum, Cigars, Beer), and the Timber chain (Lumberjack,
  Timber Yard).
- [x] Every cloned `FactoryBuilding7` carries `IsMainFactory 0`, hand-checked (24/24).
- [x] Chain assets and production recipes, with workforce per building.
- [x] Three tier tabs and five sorted tabs, harbour subcategories nested by `Building`.
- [x] `ConstructionMenu (25000035)` Colony01 lists patched additively; the Comerciante tab
  joins when it has content.
- [x] No ornaments.

## Phase 5 — progression, expedition, specialists, unique system

- [x] Tier 2 and tier 3 progression triggers with catch-up thresholds.
- [x] Discovery `Expedition` + `SouthAmerica` `ExpeditionSlot`, gated at Old World
  Artisans, with a creative twin. The engine unlocks the session on success; no reveal
  trigger ships.
- [x] 14 specialists with real chain effects, in `[Component] Items`, delivered by the
  Iximil Discovery reward instead of a vanilla pool.
- [x] Green Gold Cycle: three phases, buff pools, newspaper articles, timed state machine
  scoped to Iximil, with the creative twin unlocking all production and chains.
- [x] Forked field modules `2001204160`-`2001204162`; vanilla field-module text is no
  longer redefined.

## Phase 6 — SBR and Streets Unified

- [x] Root dependency on `Streets_Unified`, `LoadAfterIds` on it; now shipped as the `[Component] Streets Unified` submod inside SBR.
- [x] Streets `101308` / `101309` in `keep_unlocked`.
- [x] SBR fragment `configs/sessions/iximil.json`, `guid_range` 4900-4929.
- [x] Emit SBR; registry updated; 156 SBR tests pass.
- [x] No SBR core change.

## Phase 7 — verification and report

- [x] `python3 -I Scratch/anno_lint.py` on Iximil, exit 0 (10/10).
- [x] `python3 -I Scratch/validate_mod.py` on Iximil, exit 0.
- [x] XSD gate on all Iximil XML, exit 0 (94 files).
- [x] `Bin/gate` on Iximil, exit 0.
- [x] Iximil-specific test suite `Scratch/test_iximil.py`: 11/11 checks, exit 0.
- [x] Hand-check what the gates cannot see: products above `2001202082`, icon paths,
  inline text, `120055` storage membership, `IsMainFactory`, slot resolution.
- [x] Game symlink created: `mods/TheGoldenFibre`.
- [x] First launch 2026-11-30: all eight parts load and the game reaches the main menu.
  One map load-order warning found and fixed; the travel link needs the next launch.
- [x] Full report in `TheGoldenFibre/REPORT.md` and the session reply.

## Phase 8 — audit fixes (2026-12-01)

Full status per finding: `AUDIT-RESOLUTION-2026-12-01.md`.

- [x] Bootstrap workforce: the four Milpero basic-need processors staff from Milpero.
- [x] Big Quay, Big Depot and Commuter Pier gated at 200 Milpero in XML and SBR.
- [x] Quay `InternalID` 33/34 → 15/16.
- [x] Six stock needs gained an `Amount`; Atole uses its real vanilla rate.
- [x] Mayan Agronomist covers all seven farms, GuildHouse allocation.
- [x] Hotkey `Numpad8`.
- [x] Discovery pool carries `IgnoreUnlocks`; item assets out of SBR gating.
- [x] La Fortune stocks all 14 specialists from MidGame.
- [x] Six trade splines rebuilt to the new harbor.
- [x] Consumer, unlock, workforce and session lists rebuilt; Statistics filters wired;
  Market storage list 41 entries.
- [x] Test suite extended to 17 checks, including Beans and Squash.
- [x] DLC requirement, shipped unlock order and the deferred estate recorded in `DESIGN.md`.
- [ ] Green Gold news dispatch and buff expiry — waits on a game observation.
- [ ] Art pass — deferred.

### Fresh-save checklist

1. Start a sandbox save with Land of Harvests, Streets Unified, SBR and The Golden Fibre.
2. Reach Old World Artisans, run the Iximil discovery, and enter Iximil.
3. Build to 10 Milpero and confirm the first Milpero Hut upgrades (workforce fix).
4. Check the Harbour tab: Big Quay, Big Depot and Commuter Pier are locked until 200.
5. Check the world map: the three Iximil routes reach the pier, and `Numpad8` jumps.
6. Check a claimed island's fertility table and that the three new crops show.
7. Watch the Statistics page and the dock picker for the 13 Iximil goods.
8. Check La Fortune's offer from MidGame with pirates enabled.

## Open risks

1. Two sessions in one region is unproven in game.
2. The Green Gold Cycle is unproven in a custom session.
3. Third-tier rendering is unproven.
4. Offline gates cannot prove game behaviour.
