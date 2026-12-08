# Iximil — final build report (2026-11-30)

## 1. Summary

Iximil is built: a second session inside the vanilla New World region, with a custom
map, three population tiers, eleven products, sixteen public buildings, thirteen
production buildings and eleven chains, ten menu tabs, progression triggers, a
discovery expedition, fourteen specialists and one unique system. Every offline gate
passes. It is not yet tested in game.

This report covers what was built, how it is wired, exactly what was verified, and what
the owner must check at the first launch.

## 2. What the region is

- **Mod:** Iximil, ModID `iximil`, version `0.1.0`.
- **Type:** a session inside the vanilla New World region (`Region South America
  5000001`, menu key `Colony01`), registered with SBR.
- **Inspiration:** 1800s Yucatán, Mexico, during the henequén (sisal) boom.
- **Tiers:** Milpero (maize farmer), Henequenero (henequén worker), Comerciante (merchant).
- **Identity:** henequén fibre into rope, and rope plus cotton into hammocks.
- **GUID block:** `2001204000`-`2001204999`.

## 3. Map and session

- `iximil.a7t`, `iximil.a7te`, `iximil.a7tinfo`, 2560x2560.
- 20 elements including the start point: one fixed large anchor (`colony01_l_01`),
  2 large Starter, 3 large Normal, 3 medium, 6 small, one third-party and three
  decorative islands.
- Fertilities per island: Henequén (`2001204250`), Copal (`2001204251`), Sapodilla
  (`2001204252`), vanilla Corn (`120038`) and Cotton (`1010576`).
- Session asset `2001204000`, `Template SessionSouthAmerica`, `Region 5000001`,
  locked at `DefaultLockedState 1` until the expedition.
- Map template `2001204002` points at `data/sessions/maps/iximil/iximil.a7t`.
- World map: release entry `180036`, session list `501680`, coop icons `500927`,
  keybinding `2001271`, a marker dummy and six trade-route spline pairs.
- Inbound travel: an additive, idempotent ModOp into Marudia `2001202000`, guarded so
  it is applied once. No Land of Harvests file is edited.

## 4. Population and needs

| Tier | Residents | Rows | Basic | Luxury | Service | Lifestyle |
|---|---|---|---|---|---|---|
| Milpero `2001204010` | 10 | 18 (6/2/1/9) | Market, Tortillas, Manta, Hammock, Beans, Squash | Copal Incense, Chocolate | Chapel | Lime + 8 imports |
| Henequenero `2001204011` | 20 | 25 (10/4/2/9) | + Sisal Cloth, Burrito, Atole, Ponchos | + Chicle Gum, Honey | + Ballcourt | the same nine |
| Comerciante `2001204012` | 40 | 31 (13/6/3/9) | + Mezcal, Jalea, Perfume | + Balché, Cigars | + Teatro | Lime + 8 imports incl. Cinnamon |

The basic and lifestyle counts match vanilla Jornalero, Obrero and Artista. The luxury
counts are deliberately 2, 4 and 6, above the vanilla 1, 3 and 3, by the owner's decision.
Building-based rows sit where New Horizons puts them: the Market in basic, and Chapel,
Ballcourt and Teatro as services. Luxury is consumed goods only. Lifestyle is eight
imported goods plus Lime, the one local good.

- Population group `2001204013`, regional `Colony01`.
- Residences `2001204020` (10), `2001204021` (20), `2001204022` (40, terminal). Tiers 2
  and 3 are upgrade-only and appear in no building list.
- Three workforce products `2001204025`-`2001204027` in `WorkforceMenu 25000087`.
- Service needs: Chapel (`120050`), Boxing Arena (`1010348`) and variety theatre
  (`1010352`, the Teatro) products with no `Amount`, satisfied by radius.

## 5. Products, fertilities and lists

Thirteen products: Henequén Fibre `2001204050`, Sisal Rope `4051`, Hammock `4052`, Sisal
Cloth `4053`, Tortillas `4054`, Manta `4055`, Lime `4056`, Copal Incense `4057`, Chicle
Gum `4058`, Balché `4059`, Limestone `4060`, Beans `4061`, Squash `4062`. Three
fertilities `2001204250`-`4252`.
Per-tier consumer and unlock lists `2001204220`-`2001204225`, wired through
`KeywordFilter 501962` to the tier levels.

## 6. Buildings and chains

- Public clones `2001204100`-`2001204116`: Marketplace, Trade Union, Fire, Police,
  Chapel, Warehouse, Quay, Depot, Harbourmaster, Pier, Town Hall, Hospital, Ballcourt,
  Big Quay, Big Depot, Commuter Pier, Teatro.
- Production `2001204120`-`2001204139`, `2001204163`-`2001204166`: Henequén Plantation,
  Rope Walk, Hammock Workshop, Sisal Loom, Tortillería, Manta Loom, Limestone Quarry,
  Lime Kiln, Copal Grove, Sapadilla Grove, Balché Brewery, Maize Farm, Cotton Farm,
  Bean Farm, Squash Farm, Apiary, Chocolate Workshop, Atole Kitchen, Coffee Roastery,
  Rum Distillery, Cigar Factory, Brewery, Lumberjack, Timber Yard. Twenty-four
  production buildings.
- Chains `2001204140`-`2001204159` and the Timber chain `2001204167`; every factory
  carries `IsMainFactory 0`.
- The menu lists chains for production, so a product name expands into its chain
  buildings. Tier 1 order is Marketplace, Residence, Warehouse, Timber chain, then the
  need chains. Trade Union, Fire Station and Police Station sit at tier 2.
- The seven import-fed chains consume imported raws: Cocoa into Chocolate, Coffee Beans
  into Coffee, Sugar into Rum, Tobacco into Cigars, Hops and Malt into Beer. This is the
  cross-region pattern the owner asked for, not a pure import of finished goods.
- Forked field modules `2001204160`-`2001204162`; vanilla field text is no longer
  redefined.
- Menus `2001204180`-`2001204189`: three tier tabs, five sorted tabs, Small and Big
  Harbour subcategories nested by `<Building>`. `ConstructionMenu 25000035` is patched
  additively.
- No ornaments.

## 7. Progression, expedition and specialists

- Tier 2 at 200 Milpero (`2001204280`): Henequenero tab, Town Hall, Hospital, Ballcourt,
  Big Harbour and its buildings, Sisal Loom, Sapadilla Grove, Henequenero House.
- Tier 3 at 1000 Henequenero (`2001204281`): Comerciante tab, Balché Brewery,
  Comerciante Manor.
- Creative twin `2001204282` unlocks everything, including all chains.
- Discovery expedition `2001204270` with `ExpeditionTargetSession 2001204000`, slot
  `2001204271`, Artisan gate `2001204272` (`PopulationByLevel 15000002 >= 1`) and creative
  twin `2001204273`. No reveal trigger ships: the engine unlocks the target session on
  expedition success, the vanilla discovery shape.
- Fourteen specialists `2001204480`-`2001204493`: ten productivity items, one input
  replacement, one workforce reduction, one extra output, one town-hall farm bonus.
  Delivered by the expedition reward chain `2001204270` → decision `2001204522` → pool
  `2001204521`, which carries `IgnoreUnlocks`. Since 2026-12-01 La Fortune also stocks all
  14 in its four offering pools (192065, 192066, 192067, 192071) from MidGame, as the
  repeatable source. No vanilla pool is replaced; those four are La Fortune's alone.

## 8. The Green Gold Cycle

Three market phases, each about eight minutes: Rope Boom, Hammock Boom, Cloth Boom.

- Buffs `2001204530`-`2001204532` (+50% productivity, placeholder value).
- Target pools `2001204533`-`2001204535` for the Rope, Hammock and Cloth chains.
- Newspaper articles `2001204536`-`2001204538`, one unlocked per phase.
- State machine `2001204283`-`2001204286`, scoped by `ConditionActiveSession
  2001204000`; each phase removes the previous buff (`ActionBuff` with `AddBuff 0`) and
  arms the next. No DLC and no Festival patch.

## 9. SBR registration

- Fragment `Projects/Session Based Regions/Source/configs/sessions/iximil.json`:
  10 categories, 41 menu items, 118 content items, 20 progression items, 20 thresholds,
  15 entry items, 2 keep-unlocked streets.
- Emitted triggers: apply `2001204900`, hide `2001204901`, entry apply `2001204902`.
- Hide sets: Marudia 302, Iximil 290; each contains the other session's content.
- Registry records the three allocations; no SBR core logic changed.
- SBR suite: 156 tests, all pass.
- Streets Unified is a dependency (now shipped as the `[Component] Streets Unified` submod inside SBR); `101308` and `101309` stay unlocked.

## 10. Verification matrix

| Command | Exit | Result |
|---|---|---|
| `python3 -I Scratch/test_iximil.py` | 0 | 11/11 checks |
| `python3 -I Scratch/anno_lint.py "Projects/Anno-Forge/TheGoldenFibre"` | 0 | 10/10 |
| `python3 -I Scratch/validate_mod.py "Projects/Anno-Forge/TheGoldenFibre"` | 0 | no errors |
| XSD gate on Iximil | 0 | 94 files conform |
| `Bin/gate "Projects/Anno-Forge/TheGoldenFibre"` | 0 | all checks |
| SBR `unittest discover` | 0 | 156 tests |
| `anno_lint` on Land of Harvests | 0 | 10/10 |
| `test_loh.py` | 0 | 11/11 |
| `Bin/gate` on Land of Harvests | 0 | all checks |

Test-suite evidence: 164 GUID definitions, 207 text GUIDs, 98,343 vanilla references
scanned, 0 collisions; 11 products across 11 languages in the checked range; 68 assets
fully text-covered; every menu entry resolves; no in-tab duplicate; upgrade-only
residences in no list; 22/22 factories `IsMainFactory 0`; field modules defined; the
fragment and reward chain are consistent; 20 map elements with 0 positions off the /8
grid; 8 component manifests load after `iximil`.

## 10.1 First launch — 2026-11-30

- The game reached the main menu with 189 mods loaded.
- All eight Iximil parts loaded: root, buildables, expeditions, items, populations,
  productlists, products, triggers and the map.
- One warning: the map's inbound Marudia ModOp ran before `LoH_marudia` existed, so the
  travel entry was skipped. Fixed by adding `land_of_harvests` and `LoH_marudia` to the
  map component's `LoadAfterIds`; it applies on the next launch.
- Input was verified: a Space keypress advanced the start screen to the main menu.

## 11. Not verified in game

- Whether the map loads and the session appears and locks correctly.
- Whether the expedition gate at Old World Artisans offers the expedition in a sandbox.
- Whether two modded sessions in one region coexist cleanly under SBR.
- Whether the Green Gold Cycle repeats after its first three phases.
- Whether the third tier renders and houses upgrade to 40.
- Whether the 44 text-only `InfoDescription` entries render (LoH uses the same pattern).
- Icon and model looks; all art is placeholder vanilla.

## 12. Known findings and limitations

- `validate_mod` reports 44 `InfoDescription` GUIDs with no `Text` asset; the strings
  exist in all 11 texts files, and LoH ships the same pattern. UNVERIFIED in game.
- The fertiliser silo keeps vanilla `DLCDependency 24961` (Seeds of Change). No new
  dependency was added; the module is optional on the farms.
- The boom cycle re-arming depends on re-registering a completed trigger; UNVERIFIED.
- `xml_check` duplicate-GUID lines for the boom pools are a known false positive
  caused by reference-versus-definition lines.
- Placeholder art: groves reuse a field model, the quarry uses the Clay Pit model, the
  kiln the Brick Factory, the brewery the Rum Distillery. The art pass comes later.

## 13. How to test at the first launch

1. Start a sandbox game with Land of Harvests, Streets Unified, Session Based Regions
   and Iximil enabled.
2. In the Old World, reach the Artisan tier. The Iximil expedition should be offered.
3. Complete it and look for Iximil on the world map.
4. Enter Iximil and check the three tier tabs, the starting economy and the needs.
5. Build to 200 Milpero and 1000 Henequenero, and confirm the tier transitions.
6. Watch the newspaper for the three boom phases.
7. Round-trip to Marudia and back, and confirm neither session leaks the other's tabs.

## 14. Audit fixes — 2026-12-01

`AUDIT-2026-12-01.md` raised 6 must-fix and 8 should-fix findings. Every finding is now
fixed, resolved by an owner decision, rejected on evidence, or deferred on purpose; the
per-finding record is `AUDIT-RESOLUTION-2026-12-01.md`.

The player-visible changes:

- The first Milpero Hut can reach its upgrade: the four Milpero basic-need processors staff
  from Milpero Workforce.
- Big Quay, Big Depot and Commuter Pier stay locked until 200 Milpero.
- Six needs now have a real consumption amount; Atole uses its vanilla rate.
- Mayan Agronomist buffs all seven farms.
- The world-map hotkey is `Numpad8`, and the six trade splines reach the new harbor.
- The 13 goods now appear in the consumer, unlock, workforce, session and Statistics
  lists, and the Market stores everything a residence consumes.
- La Fortune sells the 14 specialists from MidGame; the discovery payout is reliable.
- The three required DLCs and the shipped unlock order are recorded in the design.

Offline verification after the fixes: `anno_lint` exit 0, `validate_mod` exit 0, XSD on
every file exit 0, `Bin/gate` exit 0, `test_iximil.py` 17/17 checks, SBR suite 156 tests.
None of it is game-verified; the fresh-save checklist is in `BUILD-PLAN.md` phase 8.

## 15. Records

- `TheGoldenFibre/DESIGN.md` — the design spec.
- `TheGoldenFibre/BUILD-PLAN.md` — the build ledger.
- `TheGoldenFibre/REPORT.md` — this report.
- `Scratch/test_iximil.py` — the independent suite.
- `Logs/iximil-tests-2026-11-30.log` — the run log.
- `PROJECT.md` section 16 — the project record.
