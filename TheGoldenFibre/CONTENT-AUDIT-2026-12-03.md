# The Golden Fibre / Iximil — content audit

**Date:** 2026-12-03
**Game:** Anno 1800 GU18.4 (`18.4.1412158.165275`), all DLC, English.
**Scope:** read-only. No game data, no Land of Harvests file and no SBR file was edited.
**Question:** before expanding Iximil, how do the real game and the big total-conversion mods
structure needs, chains and construction tabs — and where does Iximil fall short of that?

---

## Table of contents

1. [How to read this report](#1-how-to-read-this-report)
2. [Executive summary](#2-executive-summary)
3. [Method and evidence](#3-method-and-evidence)
4. [A. Population and needs](#4-a-population-and-needs)
5. [B. Goods and chains](#5-b-goods-and-chains)
6. [C. Construction tabs](#6-c-construction-tabs)
7. [D. Farms and fertilities](#7-d-farms-and-fertilities)
8. [E. Progression](#8-e-progression)
9. [F. The three mods, and Iximil](#9-f-the-three-mods-and-iximil)
10. [G. Patterns and rules of thumb](#10-g-patterns-and-rules-of-thumb)
11. [H. Iximil gap analysis](#11-h-iximil-gap-analysis)
12. [I. Proposed content plan](#12-i-proposed-content-plan)
13. [Open decisions](#13-open-decisions)
14. [Appendix A — vanilla product inventory](#14-appendix-a--vanilla-product-inventory)
15. [Appendix B — sources and citations](#15-appendix-b--sources-and-citations)

---

## 1. How to read this report

Every claim carries one of four labels:

| Label | Meaning |
|---|---|
| **CONFIRMED** | Proven by a file, a line, a GUID or a tool output named in the same row. |
| **LIKELY** | Consistent with two or more sources, not directly tested in game. |
| **GUESS** | An inference with nothing behind it yet. |
| **UNVERIFIED** | Not checked; do not act on it as if it were checked. |

GUIDs are always written `Name (GUID)`. Where a vanilla asset's internal `Name` is not the
in-game name, both are given, e.g. `Farmers (15000000, internal "Moderate Population 1")`.

Path shorthand used below:

| Short | Full path |
|---|---|
| `V` | `/mnt/F/Anno-Modding/Extracted/vanilla/data/config/export/main/asset/assets.xml` |
| `I` | `/mnt/F/Anno-Modding/Projects/Anno-Forge/TheGoldenFibre/` |
| `L` | `/mnt/F/Anno-Modding/Projects/Anno-Forge/LandofHarvests/` |
| `NH` | `/mnt/F/Anno-Modding/Mod-Library/new-horizons/` |
| `RTO` | `/mnt/F/Anno-Modding/Mod-Library/return-to-the-orient/` |

Vanilla is cited by GUID because `V` is a 276 MB file whose line numbers shift with every
extraction; the GUID is stable and resolvable. The mod files are cited by line because they are
small and hand-written.

---

## 2. Executive summary

| Question | Short answer | Evidence |
|---|---|---|
| Is Iximil's needs count wrong? | No. 18 / 25 / 31 rows at tiers 1 / 2 / 3 sits inside the vanilla band (17 / 24 / 28 in the New World). | §4, `I/[Component] Populations/data/panther/milpero.include.xml:22-241` |
| What is actually thin? | Production depth and bread-and-butter tabs. 13 of Iximil's 21 chains are one building deep; vanilla has **zero** one-stage chains in 128. | §5.3, §10 |
| Which tabs are thin? | Comerciante has 3 leaves (vanilla Artista 24). City 5 (vanilla New World 33). Public Services 6 (vanilla 14). Needs 13 (vanilla 30). No Culture tab at all. | §6, §11 |
| Biggest single defect class | Eight processed goods have no upstream: Copal, Chicle, Balché, Chocolate, Coffee, Rum, Cigars, Beer. Honey is a single-building raw, the same shape as vanilla fish. | §11 |
| What do the big mods do? | Every production chain they ship is at least two stages; 65–85 % are multi-input. They also add 9–10 fertilities. | §9, §10 |
| Is Iximil worse than Land of Harvests? | No. Iximil is slightly richer than LoH on every axis except multi-input. Both are far leaner than vanilla. | §9.5 |
| What should change first? | 4 local raw farms (cocoa, coffee, sugar, tobacco) + 2 refining steps (copal, chicle) + a shipyard. This converts 6 one-stage chains into two-stage chains and adds 4 fertilities. | §12 |

The one-sentence version: **Iximil's needs are already at vanilla parity; its supply lines and its
service tabs are not.** The fix is breadth and depth behind the needs, not more needs.

---

## 3. Method and evidence

### 3.1 What was read

| Source | What was extracted | Count |
|---|---|---|
| `V` | Every `<Asset>` block, then template inheritance resolved through `<BaseAssetGUID>` | 99,620 assets, 244 producing buildings |
| `V` | `PopulationLevel7` need rows, `ProductionChain` graphs, `ConstructionCategory`/`ConstructionMenu` tab trees, `Product`, `Fertility` | 14 population levels, 128 chains, 199 categories (210 resolved), 280 products, 33 fertilities |
| `I` | All 8 components; populations, products, chains, menus, triggers | 21 chains, 16 product assets, 10 categories |
| `L` | All components | 13 chains, 25 products, 9 categories |
| `NH` | All components | 45 chains, 98 products, 41 categories, 5 population levels |
| `RTO` | All files | 40 chains, 70 products, 33 categories, 2 population levels |

### 3.2 Definitions used in this report

| Term | Definition used here |
|---|---|
| **Need row** | One `<Item>` inside `PopulationLevel7/PopulationInputs`. |
| **Basic** | Has `Amount` + `SupplyWeight` + `MoneyValue`, no `HappinessValue`. |
| **Luxury** | Has `Amount` + `HappinessValue`. |
| **Service** | Has `HappinessValue` and **no** `Amount` (a radius building such as the chapel). |
| **Lifestyle** | Has `IsBonusNeed` 1 (an optional bonus need, usually an import). |
| **Building need** | Has `RequiredBuildings` (the market, the residence supply, a department store). |
| **Chain depth** | 1 + the highest `TierN` in the `ProductionChain` graph. Depth 1 = the finishing building alone; depth 2 = finishing building + one upstream; depth 3 = two upstream steps. |
| **Fan-in** | Number of direct children in the chain's `Tier1` block. Fan-in ≥ 2 = multi-input. |
| **Leaf** | One menu entry: a chain GUID or a building GUID. Nested submenus are expanded. |

The four need classes are the audit's operational definition, not an element the game ships.
**CONFIRMED** — there is no `NeedCategory` element in the serialized asset; the class is implied by
the fields above (`I/DESIGN.md:64-66`, and the field sets in
`V` `Jornaleros (15000005)` vs `Obreros (15000006)`). The game's own UI groups them as Basic /
Luxury / Lifestyle; a service building such as `chapel (120050)` is a **basic** need satisfied by a
building. This report splits "service" out only to make the building-vs-goods distinction visible.

### 3.3 Limits of this audit

- No game launch. Nothing here is verified by playing.
- Chain depth and fan-in describe the **infotip graph**, not necessarily the build order a player
  uses. **CONFIRMED** — vanilla's own "alternative production" chains list cross-region buildings
  in `Tier1` (e.g. `lemonade chain (137607)` lists a New World citrus orchard), so the graph is a
  display structure, not a build restriction.
- "Feeds" in Appendix A means direct consumption by the **root** building of a chain only. An
  intermediate that passes through a processing building (sugar cane → sugar → chocolate) shows as
  "—" for sugar in some rows.
- Counts for the mods use the mod's own files. A mod that patches a vanilla asset without shipping
  a full `<Asset>` block (a pure `ModOp merge`) is counted only where the emitted asset is visible.

---

## 4. A. Population and needs

### 4.1 The five vanilla regions at a glance

| Region (session GUID) | Session template | Population group | Tiers | Residents per residence | Fertilities |
|---|---|---|---|---|---|
| Old World / `Europe_Session (180023)` | `SessionModerate` | `Moderate Population (15000082)` | 5 (+ Scholars, + Tourists) | 10 / 20 / 30 / 40 / 50 | 7 |
| New World / `SouthAmerica_Session (180025)` | `SessionSouthAmerica` | `Colony01 Population (15000083)` | 3 | 10 / 20 / 40 | 11 |
| Enbesa / `African_Session (112132)` | `SessionSouthAmerica` | `Africa Population (114328)` | 2 | 10 / 20 | 7 |
| Cape Trelawney / `SunkenTreasures_Session (110934)` | `SessionModerate` | `Moderate Population (15000082)` | 5 | 10 / 20 / 30 / 40 / 50 | 7 (same as Old World) |
| The Arctic / `Arctic Session (180045)` | `SessionArctic` | `Arctic Population (112641)` | 2 | 10 / 20 | 6 |

**CONFIRMED** for the session templates and region GUIDs: `V` definitions of
`Europe_Session (180023)`, `SouthAmerica_Session (180025)`, `African_Session (112132)`,
`SunkenTreasures_Session (110934)` and `Arctic Session (180045)`. Cape Trelawney carries
`<Template>SessionModerate</Template>`, so it inherits the Old World population group and the
`Moderate` construction menu — it is not a separate population.

**CONFIRMED** for residents: `ResidenceBuilding` / `ResidenceBuilding7_Colony` `ResidentMax`:
`residence_tier01 (1010343)` 10 … `residence_tier05 (1010347)` 50;
`residence_colony01_tier01 (101254)` 10, `tier02 (101255)` 20, `tier03 (5405)` 40;
`residence_colony02_tier01 (114436)` 10, `tier02 (114437)` 20;
`residence_arctic_tier01 (112091)` 10, `tier02 (112652)` 20.

### 4.2 Needs per tier, counted

`B` = building need, `b` = basic good, `l` = luxury, `s` = service, `Life` = lifestyle.

| Region | Tier | Rows | B | b | l | s | Life | Rows added by this tier |
|---|---|---|---|---|---|---|---|---|
| Old World | Farmers (15000000) | 14 | 1 | 2 | 1 | 1 | 9 | — |
| Old World | Workers (15000001) | 20 | 2 | 5 | 2 | 2 | 9 | +6 |
| Old World | Artisans (15000002) | 21 | 2 | 6 | 2 | 2 | 9 | +1 |
| Old World | Engineers (15000003) | 28 | 5 | 9 | 3 | 2 | 9 | +7 |
| Old World | Investors (15000004) | 48 | 19 | 14 | 4 | 2 | 9 | +20¹ |
| Old World | Scholars (118745) | 23 | 3 | 4 | 7 | 0 | 9 | — |
| Old World | Tourists (601379) | 26 | 6 | 3 | 4 | 7 | 6 | — |
| New World | Jornaleros (15000005) | 17 | 2 | 4 | 1 | 1 | 9 | — |
| New World | Obreros (15000006) | 24 | 2 | 8 | 3 | 2 | 9 | +7 |
| New World | Artista (5403) | 28 | 2 | 11 | 3 | 3 | 9 | +4 |
| Enbesa | Shepherds (114329) | 12 | 1 | 3 | 1 | 1 | 6 | — |
| Enbesa | Elders (114330) | 20 | 1 | 7 | 4 | 2 | 6 | +8 |
| Arctic | Explorers (112642) | 12 | 2 | 4 | 0 | 0 | 6 | — |
| Arctic | Technicians (112643) | 18 | 3 | 8 | 0 | 0 | 7 | +6 |

¹ 15 of the Investor's 19 building rows are monument-module needs (`ToasterMonumentNeed`,
`BedMonumentNeed`, …). Excluding them the Investor "core" is 33 rows: 14 basic, 4 luxury,
2 service, 9 lifestyle, 3 building.

**CONFIRMED** — counts are the top-level `<Item>` count of
`PopulationLevel7/PopulationInputs` for each GUID above in `V`. The nested monument items are
excluded by depth-aware parsing; a naive regex over-counts Investors at 93.

### 4.3 The exact needs, region by region

#### Old World (Farmer → Investor)

| Tier | Basic (building) | Basic (goods) | Luxury | Service | Lifestyle (unlock at) |
|---|---|---|---|---|---|
| Farmers | market (120020) | fish (1010200), basic clothes (1010237) | schnapps (1010216) | pub (1010349) | flour 150, sugar 500, Jam 300, Local Mail 500, Region Mail 1, InterSession 1000, soap 300, herbs 1, Hibiscus 300 |
| Workers | market, school (1010351) | fish, basic clothes, sausage (1010238), bread (1010213), soap (1010203) | schnapps, beer (1010214) | pub, church (1010350) | rum 500, high-wheeler 500, Tabasco 1, Local Mail 500, Region Mail 1, InterSession 1000, beef 1, soccer balls 1, Tobacco Pipe 300 |
| Artisans | school, university (1010353) | sausage, bread, soap, canned food (1010217), sewing machines (1010206), fur coats (1010247) | beer, rum | church, variety theatre (1010352) | wool, clay, Paper 600, Local Mail 500, Region Mail 1, InterSession 1000, soccer balls 1, perfume 2700, scooter 6000 |
| Engineers | university, electric works (1010354), 3 department stores | 9 goods incl. glasses, coffee, light bulbs, Gum (135186), Typewriter (135230), Violin (135233) | rum, high-wheeler, pocket watch (1010246) | theatre, bank (1010356) | chocolate 1500, Shampoo 850, Region Mail 1, InterSession 1000, mezcal 1, ice cream 1800, medications 6000 |
| Investors | electric works, 3 department stores, 15 monument needs | 14 goods | 4 | bank, club house (1010355) | fur 100, Tapestries 1, Region Mail 1, InterSession 1000, perfume 2700, ventilators 4000, film 4000 |

**CONFIRMED** for the rows and the unlock numbers; they are read from
`Farmers (15000000)` … `Investors (15000004)` in `V`. The "unlock at N" is
`AdditionalGlobalUnlockRequirement/MinPopulationAmount`.

#### New World (Jornalero → Artista)

| Tier | Basic (building) | Basic (goods) | Luxury | Service | Lifestyle (unlock at) |
|---|---|---|---|---|---|
| Jornalero | market (120020), Hacienda supply (25546) | fried bananas (120033), ponchos (120043), schnapps, Tabasco (25506) | rum (1010257) | chapel (120050) | basic clothes, felt 600, Teff 1, Local Mail 1, Region Mail 1, InterSession 1000, soccer balls 1, Beach 1800, Cinema 4000 |
| Obrero | market, Hacienda supply | fried bananas, ponchos, burrito (120035), Tabasco, Atole (25131), coffee, bombin (120037), sewing machines | rum, beer, cigars (1010259) | chapel, Boxing Arena (1010348) | glasses 1, Typewriter 10000, Scriptures 1, Local Mail 1, Region Mail 1, InterSession 1, Beach 1800, Samba School 2700, scooter 6000 |
| Artista | Beach (6265), electric works | burrito, sewing machines, coffee, bombin, soccer balls, mezcal, jalea, perfume, ventilators, scooter, glasses | beer, cigars, ice cream (5382) | Boxing Arena, Samba School (5831), Cinema (5830) | light bulbs 1750, champagne 1, Billiard 9500, Lanterns 1000, Local Mail 1, Region Mail 1, InterSession 1, jewelry 1750, Souvenier 2000 |

**CONFIRMED** — `Jornaleros (15000005)`, `Obreros (15000006)`, `Artista (5403)` in `V`.

#### Enbesa (Shepherd → Elder)

| Tier | Basic (building) | Basic (goods) | Luxury | Service | Lifestyle (unlock at) |
|---|---|---|---|---|---|
| Shepherd | market (120020) | Goat Milk (114371), Woven Clothes (114401), Dried Meat (114359) | Tea (114390) | Music Plaza (114361) | Wanza Wood, grain, ponchos 200, canned food 1, Tabasco 1, Jam 300 |
| Elder | market | Goat Milk, Woven Clothes, Dried Meat, Ceramics (118724), Spicy Stew (114410), Scriptures (117698), Lanterns (117699) | Tea, Tapestries (114404), Tobacco Pipe (114414), glasses (120030) | Music Plaza, Monastery (114362) | cotton cloth 250, sewing machines 250, goose feathers 250, soap 300, herbs 1, orchid 2700 |

**CONFIRMED** — `Shepherds (114329)`, `Elders (114330)` in `V`.

#### Arctic (Explorer → Technician)

| Tier | Basic (building) | Basic (goods) | Luxury | Service | Lifestyle (unlock at) |
|---|---|---|---|---|---|
| Explorer | canteen (114890), heater (112708) | pemmican (112705), oil lamps (112702), sleeping bags (112701), schnapps | none | none | bread, tallow, Local Mail 100, Region Mail 1, InterSession 1000, Tabasco 1 |
| Technician | canteen, heater, post office (112693) | pemmican, oil lamps, canned food, sleds (112703), sleeping bags, schnapps, parka (112700), coffee | none | none | rum 500, dynamite 500, Region Mail 1, InterSession 1, mezcal 1, motor 4000 |

**CONFIRMED** — `Explorers (112642)`, `Technicians (112643)` in `V`. The Arctic is the one region
with **no luxury and no service** rows at all; it proves a region does not need every need class.

### 4.4 What the evidence says about needs

| Observation | Label | Evidence |
|---|---|---|
| Tier 1 always has 12–18 rows. | **CONFIRMED** | Arctic 12, Enbesa 12, Old World 14, New World 17, NH Asia 15, RTO Nomads 17, Iximil 18. |
| Tier 2 always has 18–28 rows (RTO is the outlier at 33). | **CONFIRMED** | Arctic 18, Enbesa 20, Old World 20, New World 24, NH Asia 22, Iximil 25, RTO Envoys 33. |
| Only the top tier is allowed to be large (28–48). | **CONFIRMED** | Artista 28, Engineers 28, Investors 48. |
| Lifestyle is 6–9 rows and is the largest single class at every tier. | **CONFIRMED** | Every row above; Arctic 6–7, all others 9. |
| Lifestyle unlocks are staggered at population counts 1 → 6000, roughly 9 steps per tier. | **CONFIRMED** | The unlock columns above; all values from `MinPopulationAmount`. |
| A 2-tier region is a legitimate shape (Enbesa, Arctic). | **CONFIRMED** | §4.1. |
| Luxury need counts scale 1 / 2–3 / 3–4 with tier; Iximil's 2 / 4 / 6 is above vanilla by owner decision. | **CONFIRMED** | `I/DESIGN.md:86-88`; vanilla 1/3/3 in the New World. |

---

## 5. B. Goods and chains

### 5.1 Chain depth in one table

| Source | Chains | Depth 1 | Depth 2 | Depth 3 | Depth 4 | Multi-input (fan-in ≥ 2) |
|---|---|---|---|---|---|---|
| Vanilla — all regions | 128 | **0** | 45 (35 %) | 57 (45 %) | 26 (20 %) | 83 (65 %) |
| New Horizons | 45 | **0** | 19 (42 %) | 21 (47 %) | 5 (11 %) | 36 (80 %) |
| Return to the Orient | 40 | **0** | 10 (25 %) | 19 (48 %) | 11 (27 %) | 34 (85 %) |
| Land of Harvests | 13 | **0** | 8 (62 %) | 5 (38 %) | 0 | 2 (15 %) |
| **Iximil** | **21** | **13 (62 %)** | 7 (33 %) | 1 (5 %) | 0 | **1 (5 %)** |

**CONFIRMED** — every row was computed from the `ProductionChain` blocks in the source named:
`V` (128 chains), `NH` (45), `RTO` (40), `L` (13), `I` (21). A depth-1 chain is a
`ProductionChain` with no `Tier1` block. Vanilla has none:
`colony01 timber chain (500904)` is the shortest shape at depth 2 (Timber Yard ← Lumberjack).

### 5.2 Vanilla chains by region

| Region | Chains | Depth mix | What the region is |
|---|---|---|---|
| Old World (+ Cape) | 50 | 2:10, 3:31, 4:9 | 5 tiers of processed goods, plus the Land of Lions "alternative production" import chains |
| New World | 38 | 2:17, 3:15, 4:6 | 3 tiers; every consumed good has a local raw |
| Enbesa | 16 | 2:7, 3:7, 4:2 | 2 tiers, 7 fertilities |
| Arctic | 6 | 2:4, 3:2 | 2 tiers, 6 fertilities, no luxury/service |
| Unassigned (DLC multi-factory / scenario) | 18 | 2:7, 3:2, 4:9 | High Life, Docklands, scenario chains |

**CONFIRMED** — per-region assignment uses the root building's `AssociatedRegions`; Arctic is
assigned by the `FactoryBuilding7_Arctic` template because Arctic buildings carry no
`AssociatedRegions` element.

### 5.3 The New World chain catalogue (the model Iximil imitates)

| Chain (GUID) | Depth | Output | Inputs | Shape |
|---|---|---|---|---|
| `AluminiumChain (1351)` | 2 | Aluminium | Bauxite, coal | two-stage, multi-input |
| `Ballsports Chain (5806)` | 2 | soccer balls | nandu leather, caoutchouc | two-stage, multi-input |
| `Jalea Chain (5813)` | 2 | jalea | squid, herbs, corn | two-stage, 3-input |
| `Scenario02 Atole Chain (25375)` | 2 | Atole | corn, sugar cane | two-stage, multi-input |
| `colony01 burrito chain (500911)` | 2 | burrito | beef, corn | two-stage, multi-input |
| `colony01 coffee chain (500913)` | 2 | coffee | coffee beans | two-stage, field |
| `colony01 fried bananas chain (500905)` | 2 | fried bananas | fish oil, bananas | two-stage, multi-input |
| `colony01 ponchos chain (500908)` | 2 | ponchos | alpaca wool | two-stage, field |
| `colony01 rum chain (500906)` | 2 | rum | wood, sugar cane | two-stage, multi-input |
| `chocolate chain (500014)` | 3 | chocolate | sugar, cocoa | three-stage, multi-input |
| `cigars chain (500018)` | 3 | cigars | inlay, tobacco | three-stage, multi-input |
| `Perfume Chain (5811)` | 3 | perfume | orchid, Ethanol, Coconut Butter | three-stage, 3-input |
| `Mezcal Chain (6610)` | 3 | mezcal | Citrus, sugar, herbs | three-stage, 3-input |
| `chewing gum chain (137604)` | 3 | Gum | caoutchouc, sugar, Cinnamon | three-stage, 3-input |
| `Ice Cream Chain (5465)` | 4 | ice cream | milk, chocolate, Citrus | four-stage, multi-input |
| `Scooter Chain (5823)` | 4 | scooter | motor, dyes, caoutchouc | four-stage, 3-input |

**CONFIRMED** — `V`, the `ProductionChain` blocks named. Full per-region chain lists are in
Appendix A by product; the complete 128-chain dump was built from `V` for this audit.

### 5.4 What a chain is, structurally

A `ProductionChain` asset is a **display graph**: `<Building>` is the finishing building, and the
nested `<Tier1><Item>…` list is what feeds it. Depth is the highest `TierN`. **CONFIRMED** by
`colony01 timber chain (500904)`: `<Building>101261</Building>` (Timber Yard) and one `Tier1` item
`101260` (Lumberjack). Vanilla never ships a chain with an empty `Tier1`.

Consequence: **a single factory with no upstream is not a vanilla chain.** Vanilla lists a raw
building directly in the tier tab instead (e.g. `coastal_01 (Fish Coast Building) (1010278)` sits
in the Farmer tab as a building, not as a chain). **CONFIRMED** —
`V` `ConstructionCategory sa construction menu 1 (tier) (25000193)` and
`moderate construction menu 1 (tier) (25000189)`.

### 5.5 Product counts by region

| Region | Product assets | Resource | Intermediate | Supply | Happiness | Other |
|---|---|---|---|---|---|---|
| Old World | 103 | 16 | 16 | 23 | 5 | 43 (commercial supply, public supply/happiness, bus/air-mail, DLC) |
| New World | 53 | 22 | 12 | 13 | 1 | 5 (public/air-mail) |
| Enbesa | 34 | 11 | 7 | 6 | 3 | 7 |
| Arctic | 19 | 7 | 0 | 6 | 0 | 6 |

**CONFIRMED** — `Product` assets in `V` grouped by `Product/AssociatedRegion` and
`Product/ProductCategory`. Category GUIDs resolve as `11702 Resource`, `11703 Intermediate Good`,
`11704 Supply Good`, `11705 Happiness Good`, `11707 Construction Material`,
`11708 Public Supply`, `11709 Public Happiness`, `135875 Commercial Supply`.

---

## 6. C. Construction tabs

### 6.1 Tab order per region

The tab list lives in `ConstructionMenu (25000035)` / `RegionMenu/<region>/CategoryMode`.
There are exactly four region keys: `Moderate`, `Colony01`, `Arctic`, `Africa`. **CONFIRMED** —
`V` `ConstructionMenu (25000035)`.

| Region | Tier tabs, in order | Sorted tabs, in order |
|---|---|---|
| Old World (+ Cape) | Farmers (25000189), Workers (25000190), Artisans (25000191), Engineers (25000192), Tourism (132779), Investors (500447), Scholars (502107) | Materials (500943), City (500092), Public Services (500094), Needs (500945), Harbour (500111), Culture (500116) |
| New World | Jornalero (25000193), Obrero (25000194), Artista (5466) | Materials (500949), City (500137), Public Services (500138), Needs (500950), Harbour (500149), Culture (500150) |
| Arctic | Explorers (112790), Technicians (112791) | Materials (116342), City (116343), Needs (116344), Harbour (116345) |
| Enbesa | Shepherds (114553), Elders (114554) | Materials (119011), City (119012), Needs (119024), Harbour (119014), Culture (119015) |

**CONFIRMED** — the exact `<Category>` order inside `ConstructionMenu (25000035)` in `V`.

### 6.2 Leaves per tab (submenus expanded)

| Tab | Old World | New World | Arctic | Enbesa |
|---|---|---|---|---|
| Tier 1 | 10 | 27 | 12 | 40¹ |
| Tier 2 | 20 | 50 | 19 | 18 |
| Tier 3 | 34 | 24 | — | — |
| Tier 4 | 22 | — | — | — |
| Tier 5 | 31 | — | — | — |
| Scholars / 6th | 15 | — | — | — |
| Materials | 14 | 12 | 2 | 4 |
| City | 20 | 33 | 13 | 14 |
| Public Services | 17 | 14 | — | — |
| Needs | 49 | 30 | 10 | 12 |
| Harbour | 24 | 23 | 8 | 14 |
| Culture | 16 | 5 | — | 19 |

¹ Enbesa's tier 1 count includes two ornament submenus (14 park ornaments + 3 fences + 2 trees);
the production content is about 20 leaves.

**CONFIRMED** — computed by walking every `ConstructionCategory` `BuildingList` recursively from
the tab GUIDs above in `V`.

### 6.3 What lands where

The New World is the cleanest model because Iximil is a New World session. Its tier tabs are:

| Tier tab | Contents (evidence: `V` category 25000193 / 25000194 / 5466) |
|---|---|
| Jornalero (25000193) | street, Marketplace (101257), Jornalero residence (101254), Warehouse I (101323), **timber chain (500904)**, **fried bananas chain (500905)**, Trade Union (101284), **rum chain (500906)**, **fur coats chain (501637)**, **sails chain (500907)**, **Small Harbour submenu (501007)**, **ponchos chain (500908)**, Caoutchouc Farm (1010333), orchard submenu (7425), Fire, Police, Chapel |
| Obrero (25000194) | street, **brick chain (500910)**, Hacienda submenu (7281), **burrito chain (500911)**, Town Hall, post submenu (2280), **AluminiumChain (1351)**, **coffee chain (500913)**, Boxing Arena, Gold Ore Mine, **Big Harbour submenu (501008)**, **bombin chain (500912)**, **beer chain (501429)**, Hospital, **oil chain (500916)**, airship submenu, **sewing machines chain (501254)**, **cigars chain (500914)**, **chocolate chain (500909)**, 3 High Life chains, Zoo, Museum, Botanical Garden |
| Artista (5466) | 14 chains: Aluminium sewing machines, Ballsports, Mezcal, oil (Artista), Jalea, Ice Cream, Fire Extinguisher, Perfume, Samba School service, Police Equipment, Ventilator, Cinema service, Medicine, Scooter; plus Beach ornament submenu and the stadium monument |

**CONFIRMED** — the tree dump of `25000193`, `25000194`, `5466`.

The pattern is explicit: **the tier tab is where a new tier's production chains live**, in the
order the tier consumes them, with public buildings interleaved and harbour as a nested submenu.

### 6.4 Sorted tabs and how they differ

| Sorted tab | What it holds | New World example |
|---|---|---|
| Materials | raw extraction: timber, mines, farms that feed other chains | 12 leaves: timber, brick, aluminium, gold, caoutchouc, orchards |
| City | residence, marketplace, warehouse, institutions, malls, post, airship | 33 leaves |
| Public Services | fire, police, chapel, boxing arena, hospital, beach | 14 leaves |
| Needs | every processed/finished-good chain | 30 leaves, 23 of them chains |
| Harbour | quays, depots, shipyards, towers, oil harbour, trading company | 23 leaves |
| Culture | zoo, museum, botanical garden, monuments | 5 leaves |

**CONFIRMED** — `V` categories 500949, 500137, 500138, 500950, 500149, 500150.

### 6.5 Submenu nesting

A child category nests by its GUID appearing in the parent's `BuildingList` as
`<Item><Building>CHILD_GUID</Building></Item>`, and **only** there (it is not also added to the
region's tier list). **CONFIRMED** — `Small Harbour (501007)` appears inside
`sa construction menu 1 (tier) (25000193)`, and `Big Harbour (501008)` inside
`sa construction menu 2 (tier) (25000194)`.

| Region | Submenu (GUID) | Parent tab |
|---|---|---|
| Old World | harbour 01 (500952) | Workers |
| Old World | harbour 02 (500953) | Artisans |
| Old World | harbour 03 (500954) | Engineers |
| New World | harbour 01 (501007) | Jornalero |
| New World | harbour 02 (501008) | Obrero |
| Arctic | harbour (112792) | Technicians |
| Enbesa | harbour 01 (114555) | Shepherds |
| Enbesa | harbour 02 (117897) | Elders |

**CONFIRMED** — the submenu GUIDs are children in the parent `BuildingList`.

### 6.6 Tab balance, measured

| Metric | Old World | New World | Enbesa | Arctic |
|---|---|---|---|---|
| Leaves per tier tab (mean) | 22 | 34 | 29 | 16 |
| Largest sorted tab | Needs 49 | City 33 | Culture 19 | City 13 |
| Smallest sorted tab | Materials 14 | Culture 5 | Materials 4 | Materials 2 |
| Sorted-tab leaves total | 140 | 117 | 63 | 33 |

**CONFIRMED** — from §6.2.

---

## 7. D. Farms and fertilities

### 7.1 Fertility count per region

| Region | Fertilities | Fertilities used by a farm/hunter |
|---|---|---|
| Old World (+ Cape) | 7 | Grain (1010571), Hops (1010572), Potato (1010569), Fur (1010581), Paprika (1010570), Grapes (120013), Niter (120017) |
| New World | 11 | Sugar Cane (1010573), Tobacco (1010577), Cotton (1010576), Cocoa (1010575), Caoutchouc (1010574), Coffee (120039), Banana (120040), Corn (120038), Pearls (120018), Herbs (6250), Orchid (6251) |
| Enbesa | 7 | Flax (114343), Hibiscus (114352), Teff Grass (114345), Indigo (114347), Spices (114348), Beeswax (114349), Seafood (118727) |
| Arctic | 6 | Tree (114236), Caribou (112858), Bear (112859), Fur (1010581), Whale (115264), Seal (112860) |

**CONFIRMED** — `Fertility` assets in `V` and the `NeededFertility` element on the producing
building. 33 `Fertility` assets exist in total; some are shared between regions (Fur, Tree).

### 7.2 The New World raw → farm → processed chain map

| Fertility | Farm (GUID) | Raw product | Consumed by |
|---|---|---|---|
| Sugar Cane (1010573) | Sugar Cane Farm (1010329) | sugar cane (1010251) | `rum chain (500906)`; also Sugar Processing → sugar |
| Tobacco (1010577) | Tobacco Farm (1010330) | tobacco (1010252) | `cigars chain (500018)` |
| Cotton (1010576) | Cotton Farm (1010331) | cotton (1010253) | Cotton Cloth Processing → cotton cloth |
| Cocoa (1010575) | Cocoa Farm (1010332) | cocoa (1010254) | `chocolate chain (500014)` |
| Caoutchouc (1010574) | Caoutchouc Farm (1010333) | caoutchouc (1010255) | `chewing gum chain (137604)`, Ballsports |
| Coffee (120039) | Coffee Beans Farm (101251) | coffee beans (120031) | `coffee chain (500913)` |
| Banana (120040) | Banana Farm (101263) | bananas (120041) | `fried bananas chain (500905)` |
| Corn (120038) | Corn Farm (101270) | corn (120034) | `burrito chain (500911)`, Atole |
| Pearls (120018) | Pearls Coast Building (1010339) | pearls (1010256) | `jewelry chain (500022)` (Old World) |
| Herbs (6250) | Herb Farm (5463, DLC12) | herbs (5383) | `Jalea Chain (5813)`, Mezcal |
| Orchid (6251) | Orchid Farm (5814, DLC12) | orchid (5386) | `Perfume Chain (5811)` |

**CONFIRMED** — the farm↔fertility pairs are `NeededFertility` on each farm in `V`; the consumer
column is the root building's `FactoryInputs`.

### 7.3 Non-fertility raw goods

Not every raw good needs a fertility. The New World also extracts cattle, alpaca wool, fish oil,
salt, squid and minerals from buildings with no fertility. The Old World extracts clay, fish,
quartz sand, coal, iron, zinc, copper, cement and oil the same way. **CONFIRMED** — those farms and
mines carry no `NeededFertility` in `V`.

The rule the evidence supports: **a crop that is a headline good of the region gets a fertility; a
generic extraction building does not.** Old World 7 fertilities against ~14 extraction buildings is
the clearest example.

---

## 8. E. Progression

### 8.1 The mechanism

Vanilla has **no per-building unlock threshold in the asset layer**.

| Element searched in `V` | Hits |
|---|---|
| `<PopulationThreshold` | 0 |
| `<UnlockThreshold` | 0 |
| `<RequiredPopulation` | 0 |
| `<PopulationCondition` | 0 |
| `<UnlockableFeature` | 0 |

**CONFIRMED** — grep counts over the whole 276 MB file. `PopulationLevel7` has no unlock list; its
only children are `PopulationInputs`, `DefaultResidence`, `PopulationOutputs`,
`PopulationParticipant`, `PopulationAtWorkParticipant` and `MoodText`. **CONFIRMED** — element dump
of `Farmers (15000000)`.

What the asset layer does control:

1. **Tier availability.** A residence upgrades at `ResidentsRequiredForUpgrade` (equal to
   `ResidentMax`), and the next tier's tab becomes available. The tier tab's leaves are therefore
   the assets that enter the menu at that step.
2. **Lifestyle stagger.** Each lifestyle need carries
   `AdditionalGlobalUnlockRequirement / Population / MinPopulationAmount`, so it unlocks part-way
   through the tier. This is the only per-asset progression in the data.

The engine behaviour (buildings unlock with the tier, not by a hidden trigger) is **LIKELY** —
consistent with the empty asset layer, not verified in game.

### 8.2 How many assets unlock at each step

| Region | Step 1 | Step 2 | Step 3 | Step 4 | Step 5 |
|---|---|---|---|---|---|
| Old World | 10 | +20 | +34 | +22 | +31 |
| New World | 27 | +50 | +24 | — | — |
| Enbesa | 40 | +18 | — | — | — |
| Arctic | 12 | +19 | — | — | — |

**CONFIRMED** — leaves per tier tab, §6.2. The body of a step is roughly: 1 residence + 1 new
street + 1–3 public buildings + 2–8 production chains + harbour submenu (where present).

### 8.3 Lifestyle unlock ladder

Across every tier the lifestyle needs unlock at a similar ladder: **1, 100, 250–600, 850–1800,
2700–4000, 6000–10000**. Examples: `beer 1`, `soap 300`, `chocolate 1500`, `perfume 2700`,
`motor 4000`, `Typewriter 10000`. **CONFIRMED** — `MinPopulationAmount` values from `V`.

This is the closest thing vanilla has to a "content schedule", and it is the model Iximil already
follows (`I/.../milpero.include.xml:120-240`: 600, 1000, 1800, 4000).

---

## 9. F. The three mods, and Iximil

### 9.1 New Horizons (Horai / Asia)

| Property | Value | Evidence |
|---|---|---|
| Session | Horai, region key `Mod2`, session `133700000` | `NH/[Component] Main/.../assets.xml:445`; region menu `NH/[Component] Construction Menu/.../assets.xml:3-80` |
| Tiers | **2** population levels, plus a third "Industrial" tab | `NH` `Asia Population 1 (15100000)`, `Asia Population 2 (15100001)` |
| Residences | 10 and 20 residents | `residence_Asia_tier01 (1442502)`, `residence_asia_tier02 (1442503)` |
| Needs | 15 rows (1B/3b/1l/1s/9Life) and 22 rows (2B/6b/3l/2s/9Life) | top-level item count, §4 |
| Products | 98 `Product` assets — 19 resource, 13 intermediate, 11 supply, 7 happiness, plus helpers and imports | `NH` asset scan |
| Chains | **45**: depth 2 = 19, depth 3 = 21, depth 4 = 5; multi-input 36 | `NH` `ProductionChain` blocks |
| Fertilities | **10** (Lemon, Rice, Tea, Hemp, Sturgeon, Peppercorn, Silk, Ume, Bee Abundance, Soy) | `NH` `Fertility` assets |
| Tabs | 3 tier-mode tabs: Asia 1 (1445602), Asia 2 (1445603), Industrial (1445610); 5 sorted: Materials (1445609), City (1445608), Consumables (1445607), Harbor (1445641), Culture (1445642) | `NH` construction menu |
| Leaves | T1 25, T2 40, Industrial 23; Materials 6, City 15, Consumables 10, Harbor 17, Culture 10 | recursive walk |
| Beyond vanilla | A 6th Old World tier (`Moderate Population 6 (15100100)`, 41 rows), a full Asia product set, 10 fertilities, monuments, gardens, trading-company buildings | `NH` |

**CONFIRMED** for every row: read from the files named.

What New Horizons does that matters for Iximil:

1. **Three tabs, only two tiers.** The third tier-mode tab ("Industrial") is pure production — 16
   of its 23 leaves are chains — with no residence of its own. It gives the player a one-click view
   of every factory once the tier is reached. **CONFIRMED** — `NH` category `1445610`.
2. **A dedicated "Outsourced X" family.** 14 chains named `NH | Outsourced …` (Steel, Glass,
   Concrete, Dynamite, Brass, Steam Motors, Gold, Chassis, Windows, Steel Beams, Filament,
   Tallow, Electricity, Detector Receivers). These are import-fed production chains that include an
   explicit upstream step instead of hiding the import. **CONFIRMED** — `NH` `ProductionChain`
   list, e.g. `NH | Outsourced Steel Beams (1445044)`.
3. **Every consumed Asian good is a chain.** Sushi, Tea, Umeshu, Conical Hats, Jimbei, Peking Duck,
   Porcelain, Sake, Koto are all 2–4-stage chains. **CONFIRMED** — `NH` chains `1445019`–`1445056`.
4. **Fertility density.** 10 fertilities for 2 tiers and ~10 raw goods — roughly one fertility per
   headline raw. **CONFIRMED**.

### 9.2 Return to the Orient

| Property | Value | Evidence |
|---|---|---|
| Session | Orient, region key `Mod3`, session `1404000000` | `RTO/data/config/export/main/asset/assets_includes/assets_session.xml:9`; region menu `.../construction_categories/assets__index.xml:9-34` |
| Tiers | **2** population levels + Scholars residence + 2 upgrade levels | `Nomads_Mod8 (1404000010)`, `Envoys_Mod9 (1404000011)`, `residence_orient_scholars (1404001113)` |
| Residences | 10, 20, 30, 40, Scholars 120 | `residence_orient_tier01 (1404000016)`, `tier02 (1404000017)`, `tier02_level2 (1404004300)`, `tier02_level3 (1404004301)` |
| Needs | 17 rows (3B/4b/3l/0s/7Life) and 33 rows (3B/9b/5l/9s/7Life) | top-level item count |
| Products | 70 — 41 resource, 7 intermediate, 2 supply, 12 public happiness, 8 other | `RTO` asset scan |
| Chains | **40**: depth 2 = 10, depth 3 = 19, depth 4 = 11; multi-input 34 | `RTO` `ProductionChain` blocks |
| Fertilities | **9** (Silk, Rose, Pomegranate, Pistachio, Olive, Date, Chickpea, Aniseed, Almond) | `RTO` `Fertility` assets |
| Tabs | 4 tier-mode tabs: 1 (1404000014), 2 (1404000015), Export (1404000884), Scholars (1404001114); 5 sorted: Materials (1404000619), City (1404000616), Needs (1404000620), Harbor (1404000618), Culture (1404000617) | `RTO` region menu |
| Leaves | T1 24, T2 52, Export 11, Scholars 14; Materials 5, City 33, Needs 32, Harbor 24, Culture 2 | recursive walk |
| Beyond vanilla | A 4-tab Orient region, 9 fertilities, 8 Marketstall buildings, a trading company, monuments | `RTO` |

**CONFIRMED** for every row.

What Return to the Orient does that matters for Iximil:

1. **Four tier-mode tabs for two population tiers.** The "Export" tab is 11 chains and nothing else;
   the "Scholars" tab is 10 chains plus the research outpost. Tabs are used as *content groupings*,
   not only as population tiers. **CONFIRMED** — `1404000884`, `1404001114`.
2. **Marketstalls.** Eight `Mall` buildings (`Marketstall_PocketWatches (1404000356)` …
   `Marketstall_Scooter (1404000369)`) become **service** need rows for the Envoys. Imported luxury
   goods are converted into a radius service instead of being consumed as goods. **CONFIRMED** —
   `Envoys_Mod9 (1404000011)` service rows; `RTO` category `1404000372`.
3. **Deep chains.** 11 of 40 chains are four stages (27 %) — the highest share of any source here.
   **CONFIRMED**.
4. **Fertility-led economy.** 9 fertilities for 2 tiers, each a named crop (date, olive, pistachio,
   almond, aniseed, rose, silk, pomegranate, chickpea). **CONFIRMED**.

### 9.3 Land of Harvests / Marudia

| Property | Value | Evidence |
|---|---|---|
| Session | Marudia `2001202000`, region `Colony01` | `L` map component |
| Tiers | 2 (Uzhavar, Vanigar); Vanigar residence is upgrade-only | `Uzhavar (2001202021)`, `Vanigar (2001202031)` |
| Residences | 10 and 20 (Vanigar 20) | `I` sibling pattern; `L` residences |
| Needs | 6 rows (1B/3b/1l/1s/0Life) and 12 rows (1B/8b/3l/0s/0Life) | top-level item count |
| Products | 25 assets: 9 resource, 4 intermediate, 7 supply, 3 happiness, 2 workforce | `L` asset scan |
| Chains | 13: depth 2 = 8, depth 3 = 5; **0 single-stage**; multi-input 2 | `L` `ProductionChain` blocks |
| Tabs | Uzhavar (2001202150), Vanigar (2001202151); Materials (2001202152), City (2001202153), Public Services (2001202154), Needs (2001202155), Harbour (2001202156); Small Harbour (2001202177), Big Harbour (2001202178) | `L` menus |
| Leaves | Uzhavar 18, Vanigar 12; Materials 2, City 5, Public Services 4, Needs 11, Harbour 8 | recursive walk |

**CONFIRMED** for every row.

LoH is the owner's own proven-working mod. It deliberately runs lean: no lifestyle needs, no
culture, a 2-leaf Materials tab, a 4-leaf Public Services tab. It still ships **zero one-stage
chains** — every one of its 13 chains has an upstream building. That is the important precedent:
*lean is allowed; a bare factory is not.*

### 9.4 Iximil as it stands

| Property | Value | Evidence |
|---|---|---|
| Tiers | 3: Milpero (2001204010), Henequenero (2001204011), Comerciante (2001204012) | `I/[Component] Populations/data/panther/*.include.xml` |
| Needs | 18 (1B/5b/2l/1s/9Life), 25 (1B/9b/4l/2s/9Life), 31 (1B/12b/6l/3s/9Life) | top-level item count |
| Product assets | 16 = 13 goods + 3 workforce | `I/[Component] Products/.../assets.xml:29-605` |
| Chains | **21**: depth 1 = 13, depth 2 = 7, depth 3 = 1; multi-input 1 (Hammock) | `I/[Component] Buildables/data/panther/production_chains.include.xml:14-644` |
| Fertilities | 3: Henequén (2001204250), Copal (2001204251), Sapodilla (2001204252) | `I/[Component] Products/.../assets.xml:537-604` |
| Tabs | 3 tier + 5 sorted + 2 harbour submenus | `I/[Component] Buildables/data/panther/construction_menus/assets.include.xml:18-547` |
| Leaves | Milpero 18, Henequenero 15, Comerciante 3; Materials 10, City 5, Public Services 6, Needs 13, Harbour 7 | recursive walk |

**CONFIRMED** for every row.

### 9.5 Cross-source comparison

| Metric | Vanilla NW | Enbesa | NH Horai | RTO Orient | LoH | **Iximil** |
|---|---|---|---|---|---|---|
| Population tiers | 3 | 2 | 2 (+1 industry tab) | 2 (+2 content tabs) | 2 | 3 |
| Need rows T1 / T2 / T3 | 17 / 24 / 28 | 12 / 20 | 15 / 22 | 17 / 33 | 6 / 12 | 18 / 25 / 31 |
| Product assets | 53 | 34 | 98 | 70 | 25 | 16 |
| Chains | 38 | 16 | 45 | 40 | 13 | **21** |
| Chains per tier | 12.7 | 8.0 | 22.5 | 10.0¹ | 6.5 | **7.0** |
| Depth-1 chains | 0 | 0 | 0 | 0 | 0 | **13** |
| Multi-input share | 82 % | — | 80 % | 85 % | 15 % | **5 %** |
| Fertilities | 11 | 7 | 10 | 9 | 3 | 3 |
| Sorted tabs | 6 | 5 | 5 | 5 | 5 | 5 (+2 sub) |

¹ RTO's four tabs if the Export and Scholars tabs are counted; 20 if only the two population tabs.

**CONFIRMED** — every cell is from the per-source sections above.

The comparison says three things at once:

- Iximil's **needs** are richer than LoH and close to the New World.
- Iximil's **product count** (13 real goods) is below every other source except LoH.
- Iximil's **chain depth** is the only source where the majority of chains are one building.

---

## 10. G. Patterns and rules of thumb

### 10.1 Chain construction

| # | Rule | Label | Evidence |
|---|---|---|---|
| G1 | A shipped `ProductionChain` is never a single building. Every vanilla and mod chain has at least one upstream step. | **CONFIRMED** | 0 depth-1 chains in `V` (128), `NH` (45), `RTO` (40), `L` (13); 13 in `I` (21). |
| G2 | A raw good that is eaten directly is listed as a **building** in the tier tab, not as a chain. | **CONFIRMED** | `Fish Coast Building (1010278)` in `moderate construction menu 1 (tier) (25000189)`; `Caoutchouc Farm (1010333)` in `sa construction menu 1 (tier) (25000193)`. |
| G3 | Multi-input is normal in a mature economy: two thirds of vanilla chains and 80–85 % of the big mods' chains take two or more inputs. | **CONFIRMED** | §5.1. |
| G4 | Depth 2 is the default for a simple good; depth 3 for a good made from a processed input; depth 4 is reserved for top-tier industrial goods. | **CONFIRMED** | Examples of vanilla depth-4 goods: ice cream, scooter, ventilator, steam carriages, advanced weapons, typewriter, violin, billiard, toys, elevator, fuel, cognac, silver coins — all Engineer/Investor tier. |
| G5 | An import-fed good is still a chain: vanilla's Land of Lions "alternative production" chains list the import source in `Tier1`; NH ships named "Outsourced" chains. | **CONFIRMED** | `lemonade chain (137607)`; `NH \| Outsourced Steel Beams (1445044)`. |
| G6 | Depth is a display choice, not a build restriction: vanilla chains include buildings from other regions (a New World orchard in an Old World lemonade chain). | **CONFIRMED** | `lemonade chain (137607)` Tier1 contains `133031` (a New World citrus tree planter). |

### 10.2 Region size and tab balance

| # | Rule | Label | Evidence |
|---|---|---|---|
| G7 | A full region runs 8–13 chains per population tier; a lean session pack runs 6–7. | **LIKELY** | Derived: NW 12.7, Enbesa 8.0, RTO 10.0, LoH 6.5, Iximil 7.0. NH's 22.5 reflects its extra Old World content. |
| G8 | A full region carries 10–18 product assets per tier; a lean pack 8–12. | **LIKELY** | NW 53/3, Enbesa 34/2, Arctic 19/2, LoH 25/2, Iximil 16/3. |
| G9 | Every region with a population has a Needs tab and a Harbour tab; every region except the Arctic has a Culture tab. | **CONFIRMED** | §6.1 tab lists. |
| G10 | Sorted-tab floor in a mature region: City ≥ 14, Needs ≥ 10, Harbour ≥ 8, Materials ≥ 2. A *full* region is City 20–33 and Needs 30–49. | **LIKELY** | §6.2; Enbesa is below the City floor (14) and Arctic far below (13). |
| G11 | The Needs tab is the largest sorted tab in the big regions (30–49 leaves) and is almost entirely chains. | **CONFIRMED** | Old World 49, New World 30, RTO 32; NH's Consumables is split from its Industrial tab, which holds the other 16 chains. |
| G12 | Harbour is always the most-nested tab (one or two submenus per region). | **CONFIRMED** | §6.5. |
| G13 | A residence is never in more than one tab; tier-2+ residences and warehouses are upgrade-only. | **CONFIRMED** | Only `residence_tier01` / `residence_colony01_tier01` appear in a tier list; `residence_colony01_tier02 (101255)` appears in none. |

### 10.3 Fertilities and progression

| # | Rule | Label | Evidence |
|---|---|---|---|
| G14 | A region has 6–11 fertilities, roughly one per headline crop; generic extraction (clay, mines, fish) has none. | **CONFIRMED** | §7.1; §7.3. |
| G15 | Building unlocks are engine-driven by the tier; the asset layer carries no per-building threshold. | **CONFIRMED** (asset layer) / **LIKELY** (engine) | 0 hits for `PopulationThreshold`/`UnlockThreshold`; `PopulationLevel7` has no unlock list. |
| G16 | Only lifestyle needs have a per-asset unlock step, on a 1 → 6000 ladder of about nine steps. | **CONFIRMED** | §8.3. |
| G17 | A tier tab's leaf count is the size of that tier's content step: 10–34 in the Old World, 24–50 in the New World. | **CONFIRMED** | §6.2, §8.2. |

### 10.4 What makes a region feel complete

| # | Statement | Label |
|---|---|---|
| G18 | Every consumed good that is **not** a pure finished import has at least one visible upstream step. This is the single strongest separator between a complete region and a sparse one. | **LIKELY** |
| G19 | A region needs at least one good whose chain is 3+ deep and multi-input, or the economy reads as flat. Every source except LoH and Iximil has several. | **LIKELY** |
| G20 | A region needs a shipyard and a harbour chain, or the player cannot project power or trade from it. Every vanilla region's harbour submenu contains one (`Sailing Shipyard (101277)` in the New World). | **CONFIRMED** (vanilla has one per region) / **LIKELY** (that it is required) |
| G21 | A 2-tier region with 12–20 need rows and 13–16 chains (Enbesa, LoH) is playable and feels finished at that scale; a 3-tier region at the same chain count (Iximil) feels thinner because each tier adds a tab with little behind it. | **GUESS** |

---

## 11. H. Iximil gap analysis

### 11.1 Every Iximil good, by chain depth

`OK` = meets G1 (≥ 2 stages) or is a raw good correctly consumed as a raw. `GAP` = a processed or
luxury good with no upstream.

| Good (GUID) | Category | Tier(s) | Chain (GUID) | Depth | Producer | Verdict |
|---|---|---|---|---|---|---|
| Henequén Fibre (2001204050) | Resource | — | Henequén Fibre chain (2001204140) | 1 | Henequén Plantation (2001204120) | OK (raw) |
| Sisal Rope (2001204051) | Intermediate | T1 | Sisal Rope chain (2001204141) | 2 | Rope Walk (2001204121) | OK |
| Hammock (2001204052) | Supply | T1 | Hammock chain (2001204142) | 3 | Hammock Workshop (2001204122) | OK (only multi-input) |
| Sisal Cloth (2001204053) | Supply | T2 | Sisal Cloth chain (2001204143) | 2 | Sisal Loom (2001204123) | OK |
| Tortillas (2001204054) | Supply | T1 | Tortillas chain (2001204144) | 2 | Tortillería (2001204124) | OK |
| Manta (2001204055) | Supply | T1 | Manta chain (2001204145) | 2 | Manta Loom (2001204125) | OK |
| Lime (2001204056) | Supply | T1 lifestyle | Lime chain (2001204147) | 2 | Lime Kiln (2001204127) | OK |
| Limestone (2001204060) | Intermediate | — | Limestone chain (2001204146) | 1 | Limestone Quarry (2001204126) | OK (raw intermediate) |
| Beans (2001204061) | Resource | T1 basic | Beans chain (2001204151) | 1 | Bean Farm (2001204133) | OK (raw, but see H.2) |
| Squash (2001204062) | Resource | T1 basic | Squash chain (2001204152) | 1 | Squash Farm (2001204134) | OK (raw, but see H.2) |
| **Copal Incense (2001204057)** | Happiness | T1 luxury | Copal Incense chain (2001204148) | **1** | Copal Grove (2001204128) | **GAP** |
| **Chicle Gum (2001204058)** | Happiness | T2 luxury | Chicle Gum chain (2001204149) | **1** | Sapadilla Grove (2001204129) | **GAP** |
| **Balché (2001204059)** | Happiness | T3 luxury | Balché chain (2001204150) | **1** | Balché Brewery (2001204130) | **GAP** (honey invisible) |
| Honey (vanilla 114370) | Supply | T2 luxury | Honey chain (2001204153) | 1 | Apiary (2001204135) | OK (single-building raw, the fish shape) |
| **Chocolate** (vanilla 1010258) | Supply | T1 luxury | Chocolate chain (2001204154) | **1** | Chocolate Workshop (2001204136) | **GAP** (cocoa import) |
| **Coffee** (vanilla 120032) | Supply | lifestyle | Coffee chain (2001204156) | **1** | Coffee Roastery (2001204138) | **GAP** (beans import) |
| **Rum** (vanilla 1010257) | Happiness | lifestyle | Rum chain (2001204157) | **1** | Rum Distillery (2001204139) | **GAP** (sugar import) |
| **Cigars** (vanilla 1010259) | Supply | T3 luxury | Cigars chain (2001204158) | **1** | Cigar Factory (2001204163) | **GAP** (tobacco import) |
| **Beer** (vanilla 1010214) | Supply | lifestyle | Beer chain (2001204159) | **1** | Brewery (2001204164) | **GAP** (hops/malt import) |
| Atole (vanilla 25131) | Supply | T2 basic | Atole chain (2001204155) | 2 | Atole Kitchen (2001204137) | OK |
| Timber (vanilla 1010196) | Construction | T1 | Timber chain (2001204167) | 2 | Timber Yard (2001204166) | OK |
| Champagne, Perfume, Jewelry, Glasses, Scriptures, Burrito, Ponchos, Mezcal, Jalea, Cinnamon | various | lifestyle / T2 / T3 | none | — | imported finished good | OK (vanilla pattern) |

**CONFIRMED** — chain depths from `I/.../production_chains.include.xml`; the eight `GAP` rows are
the processed goods whose chain has no `Tier1` block. Honey is deliberately not counted: a directly
consumed good made by one building is the vanilla fish shape (`Fish Coast Building (1010278)` in
the Farmer tab), not a broken chain.

### 11.2 The thin tabs

| Tab | Iximil leaves | Vanilla New World | Vanilla Old World | RTO | NH | Gap |
|---|---|---|---|---|---|---|
| Milpero (T1) | 18 | 27 | 10 | 24 | 25 | At parity with a lean region |
| Henequenero (T2) | 15 | 50 | 20 | 52 | 40 | **−70 %** |
| Comerciante (T3) | **3** | 24 | 34 | 14 | 23 | **−87 %** |
| Materials | 10 | 12 | 14 | 5 | 6 | OK |
| City | **5** | 33 | 20 | 33 | 15 | **−85 %** |
| Public Services | **6** | 14 | 17 | — | — | **−57 %** |
| Needs | **13** | 30 | 49 | 32 | 10 (+16 Industrial) | **−57 %** |
| Harbour | **7** | 23 | 24 | 24 | 17 | **−70 %** |
| Culture | **absent** | 5 | 16 | 2 | 10 | **missing tab** |

**CONFIRMED** — leaf counts from the recursive walk of each menu, §6.2 and §9.

Note on the Comerciante tab: it holds only the Teatro and two chains (Balché, Cigars). Vanilla's
Artista tab holds 14 chains. This is the single most visible "empty tab" in the mod.

### 11.3 Missing intermediate steps, by vanilla precedent

| Iximil good | Vanilla precedent | Missing step |
|---|---|---|
| Chocolate | `chocolate chain (500014)`: Cocoa Farm → Chocolate Maker | Cocoa Farm + Cocoa fertility |
| Coffee | `coffee chain (500913)`: Coffee Beans Farm → Coffee Maker | Coffee Farm + Coffee fertility |
| Rum | `rum chain (500906)`: Sugar Cane Farm + Wood → Rum Maker | Sugar Cane Farm + Sugar Cane fertility |
| Cigars | `cigars chain (500018)`: Inlay Processing + Tobacco Farm → Cigars Workshop | Tobacco Farm (+ optional Inlay Processing) |
| Balché | `rum chain (500906)` shape | Apiary wired as `Tier1` of Balché Brewery |
| Beer | `beer chain (500006)`: Hop Farm + Malt Processing → Beer Maker; or the Hacienda alternative from corn + grain | Hop Farm + Malt, or Maize → Brewery as a local alt |
| Copal Incense | `cigars chain (500018)` (grove → workshop) | a Copal Workshop consuming Copal Resin |
| Chicle Gum | `chewing gum chain (137604)` (Caoutchouc + Sugar + Cinnamon) | a Chicle Works consuming Sapodilla latex |
| Honey | Enbesa `Beekeeper` produces Honey as a raw; no consumer chain in vanilla | a consumer (Balché / Xtabentún) |

**CONFIRMED** for the vanilla precedents; **GUESS** for the exact Iximil building to add.

### 11.4 The four structural gaps in one line each

1. **No raw layer.** Four New World crops that Iximil's factories consume (cocoa, coffee, sugar,
   tobacco) have no farm and no fertility, so their chains are one building deep.
2. **No refining layer for the two groves.** Copal and Sapodilla produce a finished luxury straight
   from the tree.
3. **No service breadth.** City 5, Public Services 6, no Culture tab.
4. **No shipyard.** The Harbour tab is 7 buildings, none of which builds a ship.

---

## 12. I. Proposed content plan

Nothing here is allocated or authored. GUIDs and slices are proposals for the owner to approve.

### 12.1 Principle

Do not add needs. Iximil's 18 / 25 / 31 rows are already at vanilla parity. Add **depth behind the
existing needs**, then let the thin tabs fill from the chains that production creates. This keeps
the owner's fixed luxury ladder (2 / 4 / 6) intact.

### 12.2 Phase 1 — the raw layer (fixes 4 of the 8 GAPs)

| New asset | Clone from (vanilla) | Product | Fertility | Converts |
|---|---|---|---|---|
| Cocoa Farm | `Cocoa Farm (1010332)` | Cocoa Bean (new, Resource) | Cocoa (1010575) | Chocolate chain becomes depth 2 |
| Coffee Farm | `Coffee Beans Farm (101251)` | Coffee Bean (new, Resource) | Coffee (120039) | Coffee chain becomes depth 2 |
| Sugar Cane Farm | `Sugar Cane Farm (1010329)` | Sugar Cane (new, Resource) | Sugar Cane (1010573) | Rum chain becomes depth 2 (sugar cane + wood, as vanilla) |
| Tobacco Farm | `Tobacco Farm (1010330)` | Tobacco Leaf (new, Resource) | Tobacco (1010577) | Cigars chain becomes depth 2 |

Chain shapes after Phase 1:

| Chain | Before | After |
|---|---|---|
| Chocolate | Workshop only | Chocolate Workshop ← Cocoa Farm |
| Coffee | Roastery only | Coffee Roastery ← Coffee Farm |
| Rum | Distillery only | Rum Distillery ← Sugar Cane Farm (+ Timber, vanilla shape) |
| Cigars | Cigar Factory only | Cigar Factory ← Tobacco Farm (+ optional Inlay step) |

### 12.3 Phase 2 — the refining layer (fixes 4 GAPs)

| New asset | Clone from | Product | Chain |
|---|---|---|---|
| Copal Workshop | `Cigars Workshop (1010342)` shape | Copal Resin (new, Intermediate) | Copal Grove → Copal Workshop → Copal Incense (depth 3) |
| Chicle Works | `Sugar Processing (1010317)` shape | Chicle Latex (new, Intermediate) | Sapadilla Grove → Chicle Works → Chicle Gum (depth 3) |
| (no new building) | — | — | Wire Apiary (2001204135) as `Tier1` of Balché Brewery (2001204130) → depth 2 |
| Brewery re-wire | — | — | Maize Farm (2001204131) as `Tier1` of Brewery → depth 2 (local tesgüino) |

After Phase 2: all eight GAPs are closed. Henequén Fibre, Limestone and Honey remain depth-1 by
design — they are true raws.

### 12.4 Phase 3 — tier-3 breadth (fills the Comerciante tab)

| New asset | Clone from | Product | Chain | Tab |
|---|---|---|---|---|
| Vanilla Orchard | `Orchid Farm (5814)` | Vanilla Pod (Resource) | — | Materials |
| Vanilla Curing House | `Sugar Processing (1010317)` shape | Vanilla Extract (Intermediate) | Orchard → Curing House → Vanilla (Happiness) depth 3 | Needs, Comerciante |
| Achiote Farm | `Corn Farm (101270)` | Achiote Seed (Resource) | — | Materials |
| Achiote Mill | `Sugar Processing (1010317)` shape | Achiote Paste (Supply) | Farm → Mill depth 2 | Needs, Henequenero |
| Xtabentún Distillery | `Rum Maker (1010340)` | Xtabentún (Happiness) | Apiary + Aniseed (import) → Distillery depth 2, multi-input | Needs, Comerciante |

Comerciante gains: Teatro, Balché, Cigars, Vanilla, Xtabentún = **5 leaves** (from 3). Still below
vanilla's 24, but no longer a nearly empty tab.

### 12.5 Phase 4 — service, harbour and culture

| Add | Clone from | Leaves | Tab |
|---|---|---|---|
| Sailing Shipyard | `harbor_colony01_02 (Sailing Shipyard) (101277)` | 1 | Harbour + Small Harbour |
| Oil Harbour + Oil Storage | Enbesa `Oil Harbor I (119031)`, `Oil Storage (119034)` | 2 | Harbour |
| 2 harbour towers | `harbor_colony01_04 (Puckle Gun) (101563)` | 2 | Harbour |
| School | `service_02 (School) (1010360)` | 1 | Public Services |
| Post Office + Post Box | `post office standalone Colony01 (3761)`, `post box colony01 (3661)` | 2 | City |
| Museum | `culture_colony01_02 (Museum) (102283)` | 1 | Culture (new tab) |
| Zoo | `culture_colony01_01 (Zoo) (102282)` | 1 | Culture |
| Botanical Garden | `colony01_culture_03 (Botanical Garden) (114141)` | 1 | Culture |

Harbour 7 → 12; City 5 → 8; Public Services 6 → 7; Culture 0 → 3 + a tab. Every addition has a
vanilla New World precedent, so none is an invention.

### 12.6 Needs to add per tier — the honest answer

| Tier | Current | Required | Optional (only if Phase 3 ships) | Effect on the owner's 2/4/6 ladder |
|---|---|---|---|---|
| Milpero | 18 | **0** | +1 basic (Fish, if a Fish Coast building is added) | none |
| Henequenero | 25 | **0** | +1 basic (Achiote Paste) | none (basic, not luxury) |
| Comerciante | 31 | **0** | +1 luxury (Vanilla) and +1 luxury (Xtabentún) | **breaks 6 → 8** |

**Recommendation:** keep the luxury ladder at 2 / 4 / 6. Add Vanilla and Xtabentún as *basic*
goods at Comerciante (they are food/flavour, not status goods), or leave them out and ship the
chains as intermediate/content only. The decision is the owner's.

### 12.7 Proposed GUID allocation (not applied)

| Range | Use | Free today? |
|---|---|---|
| 2001204063–2001204090 | new products (Cocoa Bean, Coffee Bean, Sugar Cane, Tobacco Leaf, Copal Resin, Chicle Latex, Vanilla Pod, Vanilla Extract, Achiote Seed, Achiote Paste, Xtabentún) | Yes — 4063–4099 free |
| 2001204168–2001204178 | new `ProductionChain` assets (9) | Yes — 11 free |
| 2001204253–2001204258 | new fertilities (Cocoa, Coffee, Sugar Cane, Tobacco, Vanilla, Achiote — the first four already exist in vanilla and can be **referenced**, not re-created) | Yes — 17 free |
| 2001204600–2001204649 | new buildings/modules (17) | Needs the owner's approval; outside the declared Buildables slice |
| 2001204190 | Culture tab | Yes — 4190–4218 free |

Important: **the four crop fertilities already exist in vanilla** (`Cocoa (1010575)`,
`Coffee (120039)`, `Sugar Cane (1010573)`, `Tobacco (1010577)`). Reference them; do not create
copies. Only the three new Yucatán fertilities (Vanilla, Achiote, and optionally Aniseed) need new
assets — and Aniseed already exists under RTO, not vanilla.

### 12.8 Result if all phases ship

| Metric | Today | After |
|---|---|---|
| Chains | 21 | 30 |
| Depth-1 chains | 13 | 5 (Henequén Fibre, Limestone, Beans, Squash, Honey — all raw goods) |
| Multi-input chains | 1 | 4 (Hammock, Rum, Xtabentún, Cigars) |
| Comerciante leaves | 3 | 5 |
| City / Public Services | 5 / 6 | 7 / 7 |
| Harbour | 7 | 12 |
| Culture tab | none | 3 leaves |
| Chains per tier | 7.0 | 10.0 |

---

## 13. Open decisions

1. **GUID slice for the new buildings.** 2001204100–2001204179 has only 14 free slots
   (4117–4119, 4168–4178) and the plan needs ~17 buildings. Proposal: a new Buildables slice
   `2001204600–2001204649`. Owner approves.
2. **The luxury ladder.** Adding Vanilla and Xtabentún as luxuries takes Comerciante from 6 to 8
   and breaks the owner's deliberate 2/4/6. Options in §12.6.
3. **Culture or no culture.** The owner's rule is "no ornaments". A Museum/Zoo/Botanical Garden are
   culture buildings, not ornaments, but they are the only way to reach vanilla's Culture tab.
   Owner decides.
4. **Shipyard.** Iximil cannot build ships today. Adding one is recommended but changes the trade
   balance; owner confirms.
5. **DLC dependency.** The plan reuses no new DLC-locked goods beyond the three packs already
   declared in `I/DESIGN.md:132-135`.
6. **Chain-wrapper shape for raw needs.** Beans and Squash are wrapped in depth-1
   `ProductionChain` assets. Vanilla would list the farm directly in the tier tab (G2). Both work
   in the menu; whether to unwind the wrapper is cosmetic. **LIKELY** benign either way.

---

## 14. Appendix A — vanilla product inventory

Column 3 is "chain" when the product is a chain's finishing output, "raw, feeds …" when it is a
direct input to a chain root, and "needed directly" when it is consumed as a need without a local
chain (the vanilla import pattern). Column 4 lists the population levels that consume it.

### 14.1 Old World (78 of 83 producible goods)

| Product | Producer | Chain / role | Consumed by |
|---|---|---|---|
| grain (1010192) | Grain Farm | raw, feeds beer chain | Africa Shepherd |
| beef (1010193) | Cattle Farm | raw, feeds burrito chain | Workers |
| hops (1010194) | Hop Farm | raw, feeds beer chain | — |
| potatoes (1010195) | Potato Farm | raw, feeds schnapps chain | — |
| wood (120008) | Timber Yard | raw, feeds timber chain | — |
| wool (1010197) | Sheep Farm | raw, feeds basic clothes chain, sails chain | Artisans |
| pigs (1010199) | Pig Farm | raw, feeds sausage chain | — |
| fur (1010209) | Hunter's Cabin | raw, feeds fur coats chain | Investors |
| paprika (1010198) | Bell Pepper Farm | — | — |
| grapes (120014) | Vineyard | raw, feeds champagne chain, cognac chain | — |
| fish (1010200) | Fish Coast Building | needed directly | Farmers, Workers |
| salpeter (1010232) | Niter Coast Building | raw, feeds lemonade chain | Scholars |
| quartz sand (1010228) | Quartz Sand Coast Building | raw, feeds Lacquer chain | — |
| concrete (1010202) | Concrete Factory | chain concrete chain d3 | — |
| soap (1010203) | Soap Factory | chain soap chain d3 | Enbesa Elder, Farmers–Engineers |
| bricks (1010205) | Brick Factory | chain brick chain d2 | — |
| timber (1010196) | Timber Factory | chain timber chain d2 | — |
| fur coats (1010247) | Fur Coat Workshop | chain fur coats chain d3 | Artisans, Engineers, Tourists |
| light bulbs (1010208) | Light Bulb Factory | chain light bulb chain d3 | Artista, Engineers, Investors |
| window (1010207) | Window Factory | chain window chain d3 | — |
| sailcloth (1010210) | Sailcloth Factory | chain sails chain d2 | — |
| clay (1010201) | Clay Pit | raw, feeds brick chain | Artisans |
| chassis (1010211) | Chassis Factory | raw, feeds steam carriages chain | — |
| bread (1010213) | Bread Maker | chain bread chain d3 | Explorers, Workers, Artisans, Tourists |
| beer (1010214) | Beer Maker | chain beer chain d3 | Obrero, Artista, Workers, Artisans |
| goulash (1010215) | Goulash Factory | raw, feeds canned food chain | — |
| canned food (1010217) | Canned Food Factory | chain canned food chain d3 | Enbesa Shepherd, Technician, Artisans, Engineers, Scholars |
| schnapps (1010216) | Schnapps Maker | chain schnapps chain d2 | Arctic, Jornalero, Farmers, Workers |
| sausage (1010238) | Sausage Maker | chain sausage chain d2 | Workers, Artisans |
| champagne (120016) | Champagne Maker | chain champagne chain d3 | Artista, Investors |
| beams (1010218) | Beams Heavy Industry | chain beams chain d3 | — |
| steel (1010219) | Steel Heavy Industry | raw, feeds beams/weapons/sewing machines/concrete | — |
| coal (1010226) | Coal Heavy Industry | raw, feeds rum alt chain, aluminium | — |
| weapons (1010221) | Weapons Heavy Industry | chain weapon chain d3 | — |
| advanced weapons (1010223) | Advanced Weapons Heavy Industry | chain advanced weapons chain d4 | — |
| steam motors (1010224) | Steam Motors Heavy Industry | chain steam motor chain d3 | — |
| steam carriages (1010225) | Steam Carriages Heavy Industry | chain steam carriages chain d4 | Investors |
| brass (1010204) | Brass Heavy Industry | raw, feeds glasses/phonographs/steam motor | — |
| oil (1010566) | Oil Heavy Industry | raw, feeds fuel oil chain | — |
| iron (1010227) | Iron Mine | raw, feeds canned food chain | — |
| zinc (1010229) | Zinc Mine | — | — |
| copper (1010230) | Copper Mine | — | — |
| cement (1010231) | Cement Mine | raw, feeds concrete chain | — |
| gold ore (1010233) | Gold Ore Mine | — | — |
| tallow (1010234) | Tallow Processing | raw, feeds soap/biscuits chain | Explorers |
| flour (1010235) | Flour Processing | raw, feeds bread/biscuits chain | Farmers |
| malt (1010236) | Malt Processing | raw, feeds beer chain | — |
| basic clothes (1010237) | Weavery | chain basic clothes chain d2 | Jornalero, Farmers, Workers |
| dynamite (1010222) | Dynamite Processing | raw, feeds advanced weapons chain | Technicians |
| glass (1010241) | Glass Processing | raw, feeds window/glasses/champagne chain | — |
| inlay (1010242) | Inlay Processing | raw, feeds cigars chain | — |
| carbon filament (1010243) | Carbon Filament Processing | raw, feeds light bulb chain | — |
| high-wheeler (1010245) | High-Wheeler Workshop | chain high-wheeler chain d3 | Workers, Engineers, Investors |
| pocket watch (1010246) | Pocket Watch Workshop | chain pocket watch chain d3 | Engineers, Investors |
| sewing machines (1010206) | Sewing Machines Factory | chain sewing machines chain d3 | Enbesa Elder, Obrero, Artista, Artisans, Engineers |
| phonographs (1010248) | Phonographs Workshop | chain phonographs chain d3 | Investors, Scholars, Tourists |
| gold (1010249) | Gold Workshop | raw, feeds jewelry/pocket watch chain | — |
| jewelry (1010250) | Jewelry Workshop | chain jewelry chain d3 | Artista, Investors, Tourists |
| glasses (120030) | Glasses Workshop | chain glasses chain d3 | Enbesa Elder, Obrero, Artista, Engineers, Investors |
| fuel good (270042) | FuelStation | chain fuel oil chain d4 | — |
| Leather Shoes (114428) | Leather Shoes | chain moderate LoL leather shoes chain d2 | Scholars, Tourists |
| Suits (114430) | Suits | chain moderate LoL suits chain d3 | Scholars |
| Telephones (114431) | Telephones | chain moderate LoL telephone chain d3 | Scholars |
| Lemonade (133185) | Multifactory_Chemical_Lemonade | chain lemonade chain d3 | Tourists |
| Shampoo (133181) | Multifactory_Chemical_Shampoo | chain shampoo chain d4 | Engineers, Tourists |
| Souvenier (133532) | Multifactory_Chemical_Souvenier | chain souvenir chain d3 | Artista, Tourists |
| Jam (133183) | TreePlanter_Moderate_Jam | needed directly | Enbesa Shepherd, Farmers, Tourists |
| Cherry Wood (135087) | TreePlanter_Moderate_CherryWood | raw, feeds billiard/cognac/violin chain | — |
| Resin (135086) | TreePlanter_Moderate_Resin | raw, feeds Lacquer chain | — |
| Elevator (134623) | Multifactory_Assembly_Elevator | chain elevator chain d4 | — |
| Biscuits (135229) | Multifactory_Assembly_Cookies | chain biscuits chain d3 | Investors |
| Typewriter (135230) | Multifactory_Assembly_Typewriter | chain typewriter chain d4 | Obrero, Engineers, Investors |
| LacquerColor (135129) | Multifactory_Chemical_LaqcuerColor | chain Lacquer chain d3 | — |
| Cognac (135234) | Multifactory_Manufacturer_Cognac | chain cognac chain d3 | Investors |
| Violin (135233) | Multifactory_Manufacturer_Violin | chain violin chain d4 | Engineers, Investors |
| Billiard (135232) | Multifactory_Manufacturer_Billiard | chain billiardtable chain d4 | Artista, Investors |
| Toys (135231) | Multifactory_Manufacturer_Toys | chain toys chain d4 | Investors |
| Local Mail (535) | post office / post box | needed directly | every tier |

### 14.2 New World (48 of 66 producible goods)

| Product | Producer | Chain / role | Consumed by |
|---|---|---|---|
| sugar cane (1010251) | Sugar Cane Farm (1010329) | raw, feeds rum chain | — |
| tobacco (1010252) | Tobacco Farm (1010330) | raw, feeds cigars chain | — |
| cotton (1010253) | Cotton Farm (1010331) | raw, feeds cotton cloth | — |
| cocoa (1010254) | Cocoa Farm (1010332) | raw, feeds chocolate chain | — |
| caoutchouc (1010255) | Caoutchouc Farm (1010333) | raw, feeds chewing gum / soccer balls | — |
| coffee beans (120031) | Coffee Beans Farm (101251) | raw, feeds coffee chain | — |
| bananas (120041) | Banana Farm (101263) | raw, feeds fried bananas chain | — |
| corn (120034) | Corn Farm (101270) | raw, feeds burrito / Atole | — |
| alpaca wool (120036) | Alpaca Farm (101272) | raw, feeds ponchos chain | — |
| pearls (1010256) | Pearls Coast Building (1010339) | raw, feeds jewelry chain (OW) | — |
| fish oil (120042) | Fish Coast Building (101262) | raw, feeds fried bananas chain | — |
| cotton cloth (1010240) | Cotton Cloth Processing | chain cotton chain d2 | Enbesa Elder |
| felt (120044) | Felt Maker | raw, feeds bombin chain | Jornalero |
| bombin (120037) | Bombin Maker | chain bombin chain d3 | Obrero, Artista, Scholars, Tourists |
| rum (1010257) | Rum Maker (1010340) | chain rum chain d2 | Technician, Jornalero, Obrero, Workers–Engineers, Scholars |
| chocolate (1010258) | Chocolate Maker (1010341) | chain chocolate chain d3 | Engineers, Investors |
| coffee (120032) | Coffee Maker | chain coffee chain d2 | Technician, Obrero, Artista, Engineers, Investors |
| fried bananas (120033) | Fried Banana Maker | chain fried bananas chain d2 | Jornalero, Obrero |
| burrito (120035) | Burrito Maker | chain burrito chain d2 | Obrero, Artista |
| sugar (1010239) | Sugar Processing (1010317) | raw, feeds chocolate/mezcal/gum | Farmers |
| ponchos (120043) | Poncho Maker | chain ponchos chain d2 | Enbesa Shepherd, Jornalero, Obrero |
| cigars (1010259) | Cigars Workshop (1010342) | chain cigars chain d3 | Obrero, Artista, Investors |
| Coconut Butter (133095) | TreePlanter Coconut | raw, feeds Perfume chain | — |
| Cinnamon (133093) | TreePlanter Camphora | raw, feeds chewing gum chain | — |
| Citrus Fruits (133097) | TreePlanter Citrus | raw, feeds ice cream / mezcal | — |
| Camphor (134616) | TreePlanter Camphor | raw, feeds celluloid chain | — |
| Gum (135186) | Multifactory Gum | chain chewing gum chain d3 | Engineers, Investors |
| Ethanol (135130) | Multifactory Ethanol | chain ethanol chain d2 | — |
| Celluloid (135150) | Multifactory Celluloid | chain celluloid chain d3 | — |
| Atole (25131) | Hacienda alt production | chain Atole chain d2 | Obrero |
| Tabasco (25506) | Hacienda alt production | chain Hot Sauce d2 | Enbesa Shepherd, Explorer, Jornalero, Obrero, Workers |
| Aluminium (838) | Aluminium Smelter | chain AluminiumChain d2 | — |
| Bauxite (836) | Bauxite Ore Mine | raw, feeds AluminiumChain | — |
| SA Gas (840) | SA Gas Well | chain SAGasChain d3 | — |
| nandu leather (5384) | Nandu Farm | raw, feeds Ballsports | — |
| herbs (5383) | Herb Farm (5463) | raw, feeds Jalea / Mezcal | Enbesa Elder, Farmers |
| orchid (5386) | Orchid Farm (5814) | raw, feeds Perfume chain | Enbesa Elder |
| squid (5380) | Calamari Fishery | raw, feeds Jalea chain | — |
| jalea (5381) | Jalea Maker | chain Jalea Chain d2 | Artista |
| ice cream (5382) | Ice Cream Factory | chain Ice Cream Chain d4 | Artista, Engineers, Tourists |
| mezcal (6600) | Mezcal Maker | chain Mezcal Chain d3 | Technician, Artista, Engineers, Tourists |
| scooter (5391) | Scooter Factory | chain Scooter Chain d4 | Obrero, Artista, Artisans, Scholars |
| motor (5390) | Motor Factory | raw, feeds scooter / ventilator | Technician |
| ventilators (5395) | Ventilator Factory | chain Ventilator Chain d4 | Artista, Investors, Scholars |
| perfume (5388) | Perfume Mixer | chain Perfume Chain d3 | Artista, Artisans, Investors, Tourists |
| soccer balls (5803) | Soccer Ball Maker | chain Ballsports Chain d2 | Jornalero, Artista, Workers, Artisans |
| film (5392) | Multifactory Film | needed directly | Investors, Scholars |
| medications (5397) | Lab Medicine | needed directly | Engineers |

### 14.3 Enbesa (25 producible goods)

| Product | Producer | Chain / role | Consumed by |
|---|---|---|---|
| Wanza Wood (114356) | Wanza Woodcutter | needed directly | Shepherd |
| Flax (114365) | Flax Farm | — | — |
| Hibiscus (114364) | Hibiscus | raw, feeds tea chain | Farmers |
| Teff (114367) | Teff Farm | raw, feeds mud bricks | Jornalero |
| Indigo (114368) | Indigo Farm | raw, feeds ceramics/tapestries/scriptures | — |
| Spice (114369) | Spice Grower | raw, feeds Hot Sauce | — |
| Honey (114370) | Beekeeper | — | — |
| Sanga (114357) | Sanga Farm | raw, feeds dried meat / leather shoes | — |
| Goat Milk (114371) | Goat Farm | needed directly | Shepherd, Elder |
| Salt (114358) | Salt Coast Building | raw, feeds dried meat | — |
| Seafood (118728) | Seafood Fisher | raw, feeds spicy stew | — |
| Paper (117702) | Paper Mill | raw, feeds scriptures | Artisans |
| Linen (114391) | Linen Mill | raw, feeds tapestries / woven clothes | — |
| Spiced Teff Flour (114408) | Spiced Teff Mill | raw, feeds spicy stew | — |
| Candles (117701) | Candle Maker | raw, feeds lanterns | — |
| Dried Meat (114359) | Meat Dry-House | chain dried meat chain d2 | Shepherd, Elder |
| Woven Clothes (114401) | Weaver | chain woven clothes chain d3 | Shepherd, Elder |
| Tea (114390) | Tea Maker | chain tea chain d2 | Shepherd, Elder, Scholars |
| Ceramics (118724) | Ceramics Workshop | chain ceramics chain d2 | Elder |
| Tapestries (114404) | Tapestry Workshop | chain tapestries chain d3 | Elder, Investors, Scholars |
| Mud Bricks (114402) | Brick Dry-House | chain mud bricks chain d2 | — |
| Spicy Stew (114410) | Stew Kitchen | chain spicy stew chain d3 | Elder, Scholars |
| Tobacco Pipe (114414) | Pipe Maker | chain tobacco pipe chain d2 | Elder, Workers, Scholars |
| Scriptures (117698) | Scriptures Workshop | chain scriptures chain d3 | Elder, Obrero |
| Lanterns (117699) | Lanterns Maker | chain lanterns chain d3 | Elder, Artista |

### 14.4 Arctic (13 producible goods)

| Product | Producer | Chain / role | Consumed by |
|---|---|---|---|
| caribou meat (112694) | Caribou Hunter | raw, feeds pemmican chain | — |
| goose feathers (112697) | Goose Farm | raw, feeds sleeping bags chain | Enbesa Elder |
| bear fur (112695) | Bear Hunter | raw, feeds parka chain | Investors |
| husky (112698) | Husky Farm | raw, feeds sleds chain | — |
| whale oil (112699) | Whale Coast Building | raw, feeds oil lamps / pemmican | — |
| seal skin (112696) | Seal Hunter | raw, feeds parka / sleeping bags | — |
| sleeping bags (112701) | Sleeping Bags Factory | chain sleeping bags chain d2 | Explorer, Technician |
| oil lamps (112702) | Oil Lamp Factory | chain oil lamps chain d3 | Explorer, Technician |
| parka (112700) | Parka Factory | chain parka chain d2 | Technician |
| sled frames (112704) | Sled Frame Factory | raw, feeds sleds chain | — |
| sleds (112703) | Husky Sled Factory | chain sleds chain d3 | Technician |
| pemmican (112705) | Pemmican | chain pemmican chain d2 | Explorer, Technician |
| gas (112706) | Gas Mine | — | — |

The five Old World rows omitted are the drop-package utilities (`Bombs (846)`, `Sea Mines (847)`,
`Flyers (848)`, `Care Packages (849)`, `Water Drop (850)`). The eighteen New World rows omitted are
the scenario-silver, scenario-fuel, fertiliser and DLC lab/mall helpers (`SilverBars (24850)`,
`SilverCoins (24851)`, `SilverDust (24846)`, `Coke (24821)`, `Cyanide (24852)`,
`FakeProductWaste (25073)`, `Gum Scenario02 (24824)`, `Scenario02 Fuel (24837)`, `Fertilizer (24808)`,
`Lubricant (1414)`, `electric cable (6280)`, `minerals (5398)`, `costume (5389)`, `cuffs (5394)`,
`extinguisher (5393)`, `dyes (5400)`, `milk (5385)`, `nandu feathers (5401)`). Neither group is a
consumed good in a normal save.

**CONFIRMED** — every row is derived from the producer's `FactoryOutputs` and the consumer's
`FactoryInputs` in `V`. Rows that show "—" are staged intermediates or utilities, not omissions.

---

## 15. Appendix B — sources and citations

| Source | Path | What it answered |
|---|---|---|
| Vanilla assets | `V` | Populations, needs, products, chains, tabs, fertilities |
| Vanilla templates | `/mnt/F/Anno-Modding/Extracted/vanilla/data/config/export/main/asset/templates.xml` | Template names used in resolvers |
| Iximil design | `I/DESIGN.md`, `I/REPORT.md` | Owner decisions, current counts |
| Iximil assets | `I/[Component] Populations/...`, `I/[Component] Products/...`, `I/[Component] Buildables/...` | Needs, products, chains, tabs |
| Land of Harvests | `L` | Marudia population, products, chains, tabs |
| New Horizons | `NH` | Horai population, products, chains, tabs, fertilities |
| Return to the Orient | `RTO` | Orient population, products, chains, tabs, fertilities |
| Knowledge base | `/mnt/F/Anno-Documentation/HARD-RULES.md` | Authoring rules and gate blind spots |
| Knowledge base | `/mnt/F/Anno-Documentation/09-vanilla-data/G2-vanilla-domain-census.md` | Domain census cross-check |

### 15.1 Claims this audit could not verify

| Claim | Why | What would settle it |
|---|---|---|
| Building unlock is engine-driven by tier | No per-building threshold exists in the asset layer, but the engine is not observable offline. | A game launch: reach a tier and observe whether all its buildings unlock at once. |
| A depth-1 `ProductionChain` renders correctly | Iximil ships 13 of them; no gate and no render checks the menu. | First launch of Iximil; open the Needs tab. |
| Iximil's 3-leaf Comerciante tab is visible | It depends on SBR hide/unhide and the host `Colony01` menu. | First launch with SBR active. |
| Vanilla "Feeds" column completeness | Only direct root consumption is captured. | Not needed for the plan; noted as a limit. |
| Culture buildings do not count as "ornaments" under the owner's rule | The rule is the owner's wording, not a data fact. | Owner decision (§13.3). |
