# Iximil — design spec

Status: design detail for the build. Owner decisions are fixed and are not open for debate.
`PROJECT.md` §16 is authoritative for status and decisions; this file carries the design.

## 1. Identity

- **Mod:** Iximil, ModID `iximil`.
- **Type:** a session-based region inside the vanilla New World region
  (`Region South America (5000001)`, menu key `Colony01`), registered with SBR.
- **Inspiration:** 1800s Yucatán, Mexico, during the henequén (sisal) boom.
- **Region name:** Iximil, from *ixim*, Maya for maize.
- **Tiers:** Milpero (maize farmer, tier 1), Henequenero (henequén worker, tier 2),
  Comerciante (merchant, tier 3).
- **Signature industry:** henequén fibre into rope, and rope plus cotton into hammocks.
- **Placeholder art:** vanilla models and icons until the art pass.

## 2. Owner constraints

1. Land of Harvests is never modified. Iximil may read it and copy patterns, not files.
2. `[Shared]` products are never modified. Copy a whole folder only when it is usable
   as-is. Otherwise create our own.
3. SBR core is never modified. Iximil is added only as a session fragment and its own
   triggers, emitted by the existing emitter.
4. No game launch until the mod is complete. All checks are offline.
5. Commit after every batch, inside `Projects/Anno-Forge`, then the root pointer.
6. At most two forge agents at a time.
7. Final full report.
8. No ornaments. The mod ships none.
9. Streets Unified is a dependency, exactly as in LoH, and the two Colony01 streets stay
   unlocked everywhere (`101308`, `101309`).
10. The region is discovered by an expedition and unlocks at Old World Artisans at a set
    population, the way the vanilla New World is discovered.
11. Specialists are part of the content set: enough of them, with real effects, to cover
    every chain in the region.
12. A completeness pass must compare the mod against New Horizons and Return to the Orient
    before the final report.

## 3. GUID block

Iximil owns **`2001204000`–`2001204999`** (1,000 IDs).

| Slice | Range | Use |
|---|---|---|
| Session / map / world map | 4000–4009 | session, map template, icons, card, text |
| Populations | 4010–4049 | levels, groups, residences, workforce |
| Products | 4050–4099 | goods and descriptions |
| Buildables | 4100–4179 | buildings, modules, chains |
| Construction menus | 4180–4219 | tier and sorted tabs |
| Lists / misc | 4220–4249 | product lists, storage, pools |
| Fertilities | 4250–4269 | henequén, copal, sapodilla |
| Triggers | 4270–4319 | progression and the unique system |
| Building descriptions | 4320–4399 | `InfoDescription` GUIDs for the clones |
| Standalone texts | 4400–4479 | text assets that are not names of other assets |
| Specialists / items | 4480–4559 | 12–16 items, effects and pools |
| SBR trigger slice | 4900–4929 | declared to SBR as `guid_range` |
| Spare | 4560–4899, 4930–4999 | held back |

LoH extension reserved separately by the owner: `2001202900`–`2001203099`.
Safety gap: `2001203100`–`2001203999`.

## 4. Population model

Vanilla has no `NeedCategory` element. A need's category is implied by its fields:
basic carries `SupplyWeight` + `MoneyValue`, luxury adds `HappinessValue`, and lifestyle
adds `IsBonusNeed` + `ExcludePopulationFromMoneyAndConsumptionCalculation` +
`AdditionalGlobalUnlockRequirement`.

### 4.1 Tiers

| | Milpero | Henequenero | Comerciante |
|---|---|---|---|
| Residents | 10 | 20 | 40 |
| Upgrade at | 10 | 20 | terminal |
| Residence | Milpero Hut | Henequenero House | Comerciante Manor |
| Workforce | Milpero Workforce | Henequenero Workforce | Comerciante Workforce |

The third tier is a structural clone of the Artista pattern (terminal, 40 residents) but
built from base-game assets. Artista itself is DLC-gated (`DLCDependency 24963`) and is
used as a shape reference only.

### 4.2 Needs

Every tier keeps the needs of the tier below and adds more.

**Final counts:** 18 rows (6 basic, 2 luxury, 1 service, 9 lifestyle), 25 (10/4/2/9),
31 (13/6/3/9). Basic and lifestyle match vanilla; luxury is 2/4/6, above the vanilla
1/3/3, by the owner's decision.

**Milpero**
- Basic: Market, Tortillas, Manta, Hammock, Beans, Squash.
- Luxury: Copal Incense, Chocolate.
- Service: Chapel.
- Lifestyle: Lime, Coffee, Rum, Beer, Champagne, Perfume, Jewelry, Glasses, Scriptures.

**Henequenero**
- Basic: the six above plus Sisal Cloth, Burrito, Atole, Ponchos.
- Luxury: Copal Incense, Chicle Gum, Chocolate, Honey.
- Service: Chapel, Boxing Arena.
- Lifestyle: the same nine.

**Comerciante**
- Basic: the ten above plus Mezcal, Jalea, Perfume.
- Luxury: Copal Incense, Chicle Gum, Chocolate, Honey, Balché, Cigars.
- Service: Chapel, Boxing Arena, Teatro.
- Lifestyle: Lime, Coffee, Rum, Beer, Champagne, Jewelry, Glasses, Scriptures, Cinnamon.

Exact `SupplyWeight`, `Amount`, `MoneyValue`, `HappinessValue` and unlock counts are set in
the balancing pass, copied from the closest vanilla ratio (New World Jornalero/Obrero/
Artista).

## 5. Goods and chains

New products (all in the Iximil band):

| Good | Made from | Chain |
|---|---|---|
| Henequén Fibre | henequén fertility | Henequén Plantation → Fibre |
| Sisal Rope | Henequén Fibre | Rope Walk |
| Hammock | Sisal Rope + Cotton (vanilla) | Hammock Workshop |
| Sisal Cloth | Henequén Fibre | Sisal Loom |
| Tortillas | Corn (vanilla `120034`) | Tortillería |
| Manta | Cotton (vanilla `1010253`) | Manta Loom |
| Limestone | quarry | Limestone Quarry (intermediate) |
| Lime | Limestone | Lime Kiln |
| Copal Incense | copal fertility | Copal Grove (single stage) |
| Chicle Gum | sapodilla fertility | Sapadilla Grove (single stage) |
| Balché | Honey (vanilla `114370`) | Balché Brewery |

Vanilla goods are used as inputs only. No vanilla good is redefined.

**DLC requirement (owner decision, 2026-12-01).** Six consumed goods are vanilla products
that ship only with paid DLCs: Atole (Seeds of Change), Mezcal, Jalea and Perfume (New World
Rising), Honey and Scriptures (Land of Lions). The mod requires those three packs. They are
not replaced with custom goods, so the economy cannot run on the base game alone.

## 6. Buildings and tier placement

Cloned from vanilla, with new GUIDs. Nothing is shared with the New World menu.

**Tier 1 (Milpero):** Milpero Hut, Marketplace, Chapel, Warehouse, the Small Harbour set
(Quay, Depot, Harbourmaster, Pier), the Timber chain, Maize Farm, Cotton Farm, Henequén
Plantation, Rope Walk, Hammock Workshop, Tortillería, Manta Loom, Copal Grove, Sapadilla
Grove, Limestone Quarry, Lime Kiln, and the Beans, Squash, Honey and Chocolate chains.

**Tier 2 (Henequenero):** Henequenero House, Trade Union, Fire Station, Police Station,
Town Hall, Hospital, Ballcourt, the Big Harbour set (Big Quay, Big Depot, Commuter Pier),
Sisal Loom, and the Sisal Cloth, Chicle Gum, Atole, Coffee, Rum and Beer chains.

**Tier 3 (Comerciante):** Comerciante Manor, Teatro, Balché Brewery and the Cigar Factory.

The build deliberately unlocks Trade Union, Fire Station and Police Station at 200
Milpero rather than at entry, and Balché at 1000 Henequenero. The owner confirmed this
order on 2026-12-01. The unique estate building of the Green Gold Cycle is not built; it
is deferred and outside the current progression.

## 7. Menus and tabs

- Three tier tabs: Milpero, Henequenero, Comerciante.
- Five sorted tabs: Materials, City, Public Services, Needs, Harbour.
- Small Harbour and Big Harbour nest under the tier tabs, the way LoH nests them.
- Iximil items never enter the host sorted categories.

## 8. Map and session

- Custom map `iximil.a7t`, `iximil.a7te`, `iximil.a7tinfo`, 2560×2560.
- Island pool in GU18.4: 8 large, 10 medium and 7 small settleable base models, plus 8
  large and 10 medium river variants, 20 decorative and 2 third-party. Taludas' four
  river models are fixed map targets, not random pool assets. Randomized models load at
  most once per map. Fixed islands may repeat (UNVERIFIED).
- Built mix: one fixed large anchor, 2 large Starter, 3 large Normal, 3 medium, 6 small
  randomized, one third-party, three decorative and one start point, 20 elements. All
  positions are divisible by 8.
- Vanilla New World islands are rounded. A true peninsula silhouette needs a custom mesh,
  so the first map is a rounded main island with cays. Placeholder geometry only.
- Session asset: `Template SessionSouthAmerica`, `Region 5000001`, own map template,
  full `TransferData`, `Locked/DefaultLockedState 1` until the expedition unlocks it.
- `TemplateFilename` starts at `data/`, never contains `mods/`.
- World map: release entry `180036`, session list `501680`, coop icons `500927`,
  keybinding `2001271`, marker dummy in `world_map_01.fc.xml`, and trade-route splines
  in both directions.
- Marudia cannot be edited. The inbound travel entry is an additive, idempotent ModOp
  shipped inside Iximil with a `!~/Values/Session/TransferData/Item[Session='…']`
  condition, never a change to LoH files. Iximil declares `LoadAfterIds` on LoH.

## 9. SBR registration

One fragment at `Projects/Session Based Regions/Source/configs/sessions/iximil.json`:
`mod_id`, `session_guid`, `region: Colony01`, `script_prefix: ixi`, `guid_range`
`2001204900`–`2001204929`, all categories, all menu items, all content items, the entry
baseline, the progression items and thresholds. No SBR source change.

Streets Unified (`Streets_Unified`) is a dependency and a `LoadAfterIds` entry, as it is
for LoH, and now ships as the `[Component] Streets Unified` submod inside Session Based
Regions. The two Colony01 streets `101308` and `101309` stay in `keep_unlocked`.

## 9.1 Expedition, discovery and specialists

- **Discovery:** Iximil ships `Locked/DefaultLockedState 1`. A discovery `Expedition`
  (`ExpeditionCategory Discovery`, `ExpeditionRegion SouthAmerica`,
  `ExpeditionTargetSession` = the Iximil session) is offered through a `SouthAmerica`
  `ExpeditionSlot`, the Return to the Orient pattern. An Old World trigger gated on
  `PopulationByLevel 15000002` (Artisan) at 1 unlocks the expedition, with a creative-mode
  twin. That gate is a mod invention with no vanilla precedent, so it is UNVERIFIED until
  the first game launch.
- **Reveal:** no reveal trigger ships. The engine unlocks the target session through
  `ExpeditionTargetSession` on success, the vanilla discovery shape. The world-map lists
  are added unconditionally and the session lock hides it until then.
- **Specialists:** 12–16 specialist items, each with a real effect on one Iximil chain
  (productivity, input replacement or extra goods), acquired through the expedition, the
  specialist pool and trade. Placeholder icons until the art pass.
- **No ornaments.**

## 10. Unique system — The Green Gold Cycle

A three-phase world-market cycle, announced in the newspaper. Each phase lasts about
eight minutes and buffs one fibre chain, so the player is rewarded for diversifying
rather than building one line.

- **Rope Boom:** henequén plantations and rope walks gain productivity.
- **Hammock Boom:** hammock workshops gain productivity.
- **Cloth Boom:** sisal looms gain productivity.

Wiring: a timed trigger state machine (A resets B, B resets C, C resets A), `ActionBuff`
assets applied to chain-scoped target pools, and a newspaper article unlocked per phase
(the vanilla `NewspaperArticle` pattern, e.g. `TortillaBuilt (141875)`).

Offline checks: valid buff, pool and article assets, no DLC dependency, no global
festival patch. In-game behaviour is UNVERIFIED until the owner's test.

Fallback if the game rejects the cycle: the same three articles stay as static
announcements and the buffs are removed. The mod must still be complete without them.

## 11. Build phases

1. Verify the mechanics and scaffold the mod.
2. Completeness pass against New Horizons and Return to the Orient: expedition, specialists,
   unlock gating, Streets Unified, the full asset checklist.
3. Map, session asset, world map, travel.
4. Populations, products, fertilities, needs.
5. Building clones, chains, menus, texts.
6. Progression triggers, the expedition and the specialist set.
7. The Green Gold Cycle.
8. SBR fragment, emit, registry.
9. Gates, offline test cases, full report.

## 12. Verified mechanics and remaining unknowns

Verified 2026-11-30:

- **Tab nesting:** a child `ConstructionCategory` nests by placing its GUID as
  `<Item><Building>…</Building></Item>` in the parent's `ConstructionCategory/BuildingList`.
  Vanilla uses this for Jornalero → Small Harbour (`501007`). Do not also list the child in
  `RegionMenu/CategoryMode/Tier`, or it appears twice.
- **Third tier:** clone `residence_colony01_tier02 (101255)`, raise `ResidentMax` to 40 and
  clear `<Upgradable><NextGUID>5405</NextGUID>`. Never copy the DLC-gated Artista assets
  `PopulationLevel 5403` or `residence 5405`. Tier-2 and tier-3 residences stay out of
  every `BuildingList`.
- **Building counters:** `PlayerCounter` has 78 tokens, including `ObjectBuilt`, which takes
  a single object GUID as Context. A trigger can gate on a built building. Whether it is a
  standing or cumulative count is UNVERIFIED.
- **SBR allocation:** exactly three GUIDs per session (apply, hide, entry apply). The
  `2001204900`–`2001204929` slice is ample.
- **Service needs:** clone the plain `PublicServiceBuilding` Chapel (`101258`) or Boxing
  Arena (`101259`) as the ballcourt base, not LoH's bus variant. A service need is a
  `<Product>` entry with `HappinessValue` and **no** `Amount`.

Remaining: the distinct Colony01 island count and the final island mix, pending the map
research.
