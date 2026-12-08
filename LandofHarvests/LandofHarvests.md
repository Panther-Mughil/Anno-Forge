# LAND OF HARVESTS

> Design: `/mnt/F/Anno-Modding/PROJECT.md` §4 · Open work: §7.1 · State: §2.
> The former `Docs/` tree is archived at
> `/mnt/F/Anno-Modding/Archives/Docs-consolidated-2026-11-26/` (reskin record among it).

## OVERVIEW

- **Mod Name: Land of Harvests** — mod ID `land_of_harvests`
- **Version: Alpha**
- **Region concept: Marudia** — a Tamil Nadu-inspired session inside the New
  World region (no unique region ID; it is a session).
- **Core concept:** a farming land for the Uzhavar and Vanigar tiers, with no
  mines, rich (but uneven) fertilities, and a Tamil Nadu identity carried by
  Pongal and festival culture.
- **Dependencies:** `Streets_Unified` (streets library, now shipped as the `[Component] Streets Unified` submod of Session Based Regions), `rice-newhorizons`
  (`[Shared] Rice` sub-mod, copied from New Horizons and credited), DLC06
  (Land of Lions) for the Bazaar-based model.

## CURRENT STATE (2026-11-22)

- Marudia session, two population tiers (Uzhavar → Vanigar) and both
  residences exist; Vanigar is upgrade-only.
- **Sandhai v2 is final:** Enbesa Bazaar base, Tamil Nadu reskin (white lime
  walls, dark-red tile roof, jute awnings), two canopy stalls, 97 props.
  Asset `2001202102`, graphics under `data/panther/buildings/public/sandhai_bazaar/`.
- `[Shared] Session Based Regions` owns all session locking and unlocking.
  It hides the three base New World tabs inside Marudia, unlocks Marudia's own
  content (the 83 `content_items` declared in the SBR registry), and restores
  or relocks everywhere else, normal and creative. LoH declares the session and
  its content in the SBR registry and depends on `session_based_regions` (not
  the reverse). The old session-trigger component is archived at
  `Archives/LoH-content-triggers-2026-11-21/`, and `LoH_menugate` at
  `Archives/LoH-menugate-2026-11-21/`.
- `[Component] Triggers` (`LoH_triggers`) was rebuilt on 2026-11-22 as
  **progression only**: nine `Trigger` assets mirror Enbesa's two-tier
  schedule. It contains no session locking and no Lua.
- Character hats removed globally (invisible overlay meshes).
- Products, fertilities and all production chains are built and active; every
  `*.include.xml` under the four content components is enabled.

## DESIGN SUMMARY

Full detail, including open technical questions, is in `PROJECT.md` §4 at the workspace root.

### Progression

- Old World start → worker tier + population threshold → build and complete an
  **expedition** → claim a Marudia island → Uzhavar → (all needs) → Vanigar.
- **Marudia starting economy (2026-11-22):** at 0 Uzhavar only Sandhai, the
  Uzhavar Residence, Small Godown and the Marudia Timber chain are available;
  Koozh is greyed. 50 Koozh, 100 Veshti, 200 Paai + Kallu, 300 Therukoothu +
  Vanigar Residence. The entry baseline is SBR's `always_on_entry`; the
  thresholds are LoH triggers; the previews are unhide-only.
- **Claiming**: the island claim builds the region's trading post, so its
  vanilla cost stands — 2,500 coins + 10 timber + **8 steel beams**. A cloned
  kontor with bricks was tested and ignored by the game; steel beams are
  imported from the Old World, the same loop the New World uses.

### Uzhavar needs

1. Marketplace (Sandhai)
2. **Koozh** — Kambu farm → Koozh kitchen
3. **Veshti** (clothing; replaces the earlier Lungi idea) — Cotton farm → Weaving
4. **Paai** — Korai farm → Mat weaving

Luxury: **Kallu** (coconut grove → toddy hut) · **Therukoothu** (folk theatre)

### Vanigar needs (added on top)

| Need | Chain |
|---|---|
| Rice (shared) | Paddy farm → Rice mill (Rice Grains) → Cooking house (shared Rice) |
| Godhumai Rotti | Wheat farm → Flour mill → Rotti kitchen |
| Angavastram | Flax farm → Flax workshop → Weaving house |
| Olai Suvadi | Palm farm → Processing → Manuscript workshop |
| Chappals | Cattle farm → Tannery → Chappal workshop |

Luxury: **Vetrilai Pakku** (betel farm + areca grove → preparation house) ·
**Attar** (jasmine farm + coconut oil → perfume shop)

### Region identity

- **No mines.** Every crop can be grown across the session, but **4–6
  fertilities per island**, deliberately uneven (rice island, cotton belt, …).
- Unique systems under verification: **tank irrigation** (Eri) as the yield
  system and the **Pongal harvest cycle** (rotating crop season bonuses).
- Exporting surplus is **deferred** — it needs ships/boat models and a full
  trade loop; the fantasy stays, the implementation does not, for now.
- Open decision: can AI participants visit Marudia, and can they complete this
  progression at all?

## GUID RANGE
> **Panther - 2.001.200.000 - 2.001.229.999 (30K  GUIDs)**

## RANGE CATEGORIES

> **Land of Harvests - (2.001.202.000 - 2.001.202.499) (500 GUIDs)**
>
> Extended 2026-11-16 from the original 300 blocks: descriptions get their own
> 100-GUID band, and 100 more stay free. The parent Panther allocation is
> 2001200000-2001229999 (30k), so this is well inside it.

| Band | Range | Purpose |
|---|---|---|
| Sessions | 2001202000–2001202019 | 20 |
| Populations | 2001202020–2001202059 | 40 |
| Products | 2001202060–2001202099 | 40 |
| Buildables | 2001202100–2001202149 | 50 |
| Construction menus | 2001202150–2001202199 | 50 |
| Misc / lists / storage | 2001202200–2001202229 | 30 |
| Fertilities | 2001202230–2001202249 | 20 |
| Triggers | 2001202250–2001202299 | 50 |
| Descriptions / texts | 2001202400–2001202459 | 60 |
| Field modules (farm fields) | 2001202460–2001202471 | 10 used (Kambu, Paddy, Wheat, Flax, Cattle, Betel, Areca, Jasmine, Cotton, Korai); 2461 and 2465 retired — Coconut and Palm are FreeAreaBuildings with no modules |
| Spare (future tiers, extra chains) | 2001202472–2001202499 | 28 |
| Shared/companion mods | 2001229950–2001229999 | 50 at the end of the Panther range (Streets Unified uses 5, 45 reserved) |

***

### Sessions

> **(2.001.202.000 - 2.001.202.019) (20 GUIDs)**

1. Marudia: **2.001.202.000 - 2.001.202.019**
   - 2001202000 - SessionID
   - 2001202001 - Session Description
   - 2001202002 - Map Templated ID
   - 2001202003 - Background for the session (Trading)
   - 2001202004 - Icon for the session (Trading)
   - 2001202005 - WorldMapCardBackground / Background for the session card (World map)
   - 2001202006 - Marudia gate trigger (SBR) — allocated to [Shared] Session Based Regions; do not reuse

***

### Populations

> **(2.001.202.020 - 2.001.202.059) (40 GUIDs)**

1. 2001202020 - Marudia PopulationGroup7

2. 2001202021 - Uzhavar PopulationLevel7
3. 2001202022 - Uzhavar Angry MoodText
4. 2001202023 - Uzhavar Unhappy MoodText
5. 2001202024 - Uzhavar Neutral MoodText
6. 2001202025 - Uzhavar Happy MoodText
7. 2001202026 - Uzhavar Euphoric MoodText
8. 2001202027 - Uzhavar Workforce Product
9.  2001202028 - Uzhavar ConsumerGoods ProductList
10. 2001202029 - Uzhavar UnlockGoods ProductList
11. 2001202030 - Uzhavar WorkforceGoods ProductList

12. 2001202031 - Vanigar PopulationLevel7
13. 2001202032 - Vanigar Angry MoodText
14. 2001202033 - Vanigar Unhappy MoodText
15. 2001202034 - Vanigar Neutral MoodText
16. 2001202035 - Vanigar Happy MoodText
17. 2001202036 - Vanigar Euphoric MoodText
18. 2001202037 - Vanigar Workforce Product
19. 2001202038 - Vanigar ConsumerGoods ProductList
20. 2001202039 - Vanigar UnlockGoods ProductList
21. 2001202040 - Vanigar WorkforceGoods ProductList

***

### Products

> **(2.001.202.060 - 2.001.202.099) (40 GUIDs)** — 23 allocated, 17 free.
> Full table in `PROJECT.md` §6 at the workspace root; old set archived 2026-11-16.

- 2001202060 - Koozh (supply)
- 2001202061 - Veshti (supply)
- 2001202062 - Paai (supply)
- 2001202063 - Kallu (happiness)
- 2001202064 - Rice Grains (intermediate; final Rice is the shared 1440200)
- 2001202065 - Godhumai Rotti (supply)
- 2001202066 - Angavastram (supply)
- 2001202067 - Olai Suvadi (supply)
- 2001202068 - Chappals (supply)
- 2001202069 - Vetrilai Pakku (happiness)
- 2001202070 - Attar (happiness)
- 2001202071 - Kambu (resource)
- 2001202072 - Korai (resource)
- 2001202073 - Coconut (resource)
- 2001202074 - Palm Leaf (resource)
- 2001202075 - Cattle (resource)
- 2001202076 - Betel Leaf (resource)
- 2001202077 - Areca Nut (resource)
- 2001202078 - Jasmine (resource)
- 2001202079 - Paddy (resource)
- 2001202080 - Coconut Oil (intermediate)
- 2001202081 - Linen Fibres (intermediate)
- 2001202082 - Leather (intermediate)

### Fertilities

> **(2.001.202.230 - 2.001.202.249) (20 GUIDs)**

1. 2001202241 - Rice Fertility (Land of Harvests' own; used by Paddy Farm (2001202114). New Horizons' Rice Fertility 1414007001 is not used — only the Rice product 1440200 is shared)
2. 2001202230 - Kambu Fertility
3. 2001202231 - Korai Fertility
4. 2001202232 - (archived: Coconut Fertility — FreeArea building needs none)
5. 2001202233 - (archived: Palm Fertility — FreeArea building needs none)
6. 2001202234 - (archived: Cattle Fertility — vanilla cattle farm needs none)
7. 2001202235 - Betel Leaf Fertility
8. 2001202236 - Areca Nut Fertility
9. 2001202237 - Jasmine Fertility

### Buildables

> **(2.001.202.100 - 2.001.202.149) (50 GUIDs)**

1. 2001202100 - Dirt Road
2. 2001202101 - Stone Road
3. 2001202102 - Sandhai
4. 2001202103 - Sandhai Description
5. 2001202104 - Uzhavar Residence
6. 2001202105 - Uzhavar Residence Description
7. 2001202106 - Vanigar Residence
8. 2001202107 - Vanigar Residence Description

Chain buildings (2026-11-16):
- 2001202108 - Kambu Farm
- 2001202109 - Koozh Kitchen
- 2001202110 - Weaving House (Veshti)
- 2001202111 - Mat Weaving House (Paai)
- 2001202112 - Coconut Grove
- 2001202113 - Toddy Hut (Kallu)
- 2001202114 - Paddy Farm
- 2001202115 - Rice Mill
- 2001202116 - Cooking House (shared Rice)
- 2001202117 - Wheat Farm (full copy of vanilla Grain Farm)
- 2001202118 - Flour Mill
- 2001202119 - Rotti Kitchen
- 2001202120 - Flax Farm
- 2001202121 - Flax Workshop
- 2001202122 - Weaving House II (Angavastram)
- 2001202123 - Palm Farm
- 2001202124 - Palm Processing (Olai Suvadi)
- 2001202125 - Cattle Farm (full copy of vanilla Cattle Farm)
- 2001202126 - Tannery
- 2001202127 - Chappal Workshop
- 2001202128 - Betel Farm
- 2001202129 - Areca Grove
- 2001202130 - Betel Preparation House
- 2001202131 - Jasmine Farm
- 2001202132 - Perfume Shop (Attar)
- 2001202133 - Coconut Oil Press
- 2001202134 - Cotton Farm (copy of vanilla cotton farm)
- 2001202135 - Therukoothu Theatre (copy of vanilla Cabaret)
- 2001202136 - Godown I (copy of vanilla Warehouse I)
- 2001202137 - Godown II (copy of vanilla Warehouse II)
- 2001202138 - Godown III (copy of vanilla Warehouse III)
- 2001202139 - Korai Farm (copy of vanilla Sugar Cane Farm)
- 2001202140 - Marudia Timber Yard (clone of vanilla `factory_colony01_01` 101261)
- 2001202141 - Marudia Lumberjack (clone of vanilla `agriculture_colony01_06` 101260)

Uzhavar services (2026-11-26):
- 2001202142 - Marudia Trade Union (clone of vanilla `guild_house` 1010516)
- 2001202143 - Marudia Fire Station (clone of vanilla `institution_02` 1010463)
- 2001202144 - Marudia Police Station (clone of vanilla `institution_01` 1010462)

Their descriptions are 2001202455, 2001202456 and 2001202457. The trade union still
carries the vanilla 5-brick cost, so it is not buildable until bricks exist.

Vanigar services (2026-11-26):
- 2001202147 - Marudia Hospital (clone of vanilla `institution_03` 1010464)
- 2001202148 - Marudia Town Hall (clone of vanilla `town hall` 100415)

Their descriptions are 2001202461 and 2001202465, reusing the two retired farm-field
slots because the 2400-2459 description band is full. Both consume **Vanigar Workforce
`2001202037`** in Maintenance, sit in the Vanigar category `2001202151`, and are gated
at 300 Uzhavar by trigger `2001202285`. The Hospital joins Marudia Public Services
`2001202154`; the Town Hall joins Marudia City `2001202153`.

Both timber clones consume **Uzhavar Workforce `2001202027`**, not the vanilla Colony01
workforce the source blocks carry (`colony workforce 1` `1010366`, the Jornalero workforce).
The `Maintenance` item's `Product` was changed to `2001202027` in each building; the
inheritance map and the vanilla amounts (20 Timber Yard, 10 Lumberjack) are unchanged.

The three timber names are keyed by their asset GUIDs (`2001202140`, `2001202141`, `2001202171`)
in all 11 Buildables text files. Do not use **LineIDs** 2455–2457: they are vanilla labels
(Artisans, Engineers, Drop Goods). The GUIDs `2001202455`–`2001202457` are a different
namespace and are ours; they key the three service descriptions.

***

### Construction Menu / Production Chains

> **(2.001.202.150 - 2.001.202.199) (50 GUIDs)**

1. 2001202150 - Uzhavar Construction Category
2. 2001202151 - Vanigar Construction Category
3. 2001202171 - Marudia Timber Chain (clone of vanilla `colony01 timber chain` 500904;
   buildings `2001202140`/`2001202141`)
4. 2001202152 - Marudia Materials (sorted view: farms, mills, Marudia Timber)
5. 2001202153 - Marudia City (Sandhai, Uzhavar Residence, Small Godown)
6. 2001202154 - Marudia Public Services (Therukoothu)
7. 2001202155 - Marudia Needs (all 11 chains)

The five sorted-view tabs are inserted into
`RegionMenu/Colony01/CategoryMode/BuildingCategory/Categories`, not the Tier branch. The host New
World six stay hidden in Marudia by the gate. `2001202156` is the Marudia Harbour tab, a fifth
sorted tab listing the eight harbour buildings below.

### Harbour buildings (2026-11-26)

Each is a clone of the complete vanilla base asset, given `AssociatedRegions Colony01`, the
Colony01 model and the Colony01 quay-base ground decals (102460/102459), and workforce in
`Maintenance`. Building GUIDs from the free slots `2001202149`, `2001202157`-`2001202159`,
`2001202173`-`2001202176`; descriptions from the next free slots after the full 2400-2472 band,
`2001202473`-`2001202480`. All eight are members of `[Component] Buildables/data/panther/
harbour.include.xml` and the SBR fragment's `content_items`.

| Marudia building | GUID | Description | Vanilla base (Template) | Unlock |
|---|---|---|---|---|
| Quay | 2001202149 | 2001202473 | Quay System `1010567` (Street) | 0 Uzhavar (SBR always_on_entry) |
| Depot | 2001202157 | 2001202474 | `harbor_01 (Depot)` `1010519` (HarborDepot) | 300 Uzhavar (trigger 2001202285) |
| Harbourmaster's Office | 2001202158 | 2001202475 | `harbor_office` `100586` (HarborOffice) | 300 Uzhavar |
| Mounted Guns | 2001202159 | 2001202476 | `harbor_04 (Tower 01, Puckle Gun)` `1010522` (HarborBuildingAttacker) | 300 Uzhavar |
| Cannon Tower | 2001202173 | 2001202477 | `harbor_05 (Tower 02, Cannon Tower)` `1010523` (HarborBuildingAttacker) | 300 Uzhavar |
| Pier | 2001202174 | 2001202478 | `harbor_08 (Pier)` `100519` (HarborLandingStage7) | 0 Uzhavar (SBR always_on_entry) |
| Repair Crane | 2001202175 | 2001202479 | `harbor_07 (Repair Crane)` `1010525` (RepairCrane) | 300 Uzhavar |
| Commuter Pier | 2001202176 | 2001202480 | `harbor_16 (Commuter Pier)` `101642` (WorkforceConnector) | 300 Uzhavar |

The Quay is a Street, so it carries no `Maintenance` and no workforce line. The Pier's vanilla
`Upgradable` (Advanced Pier `125028`) is emptied. In-game rendering is not yet verified.

***

### Misc

> **(2.001.202.200 - 2.001.202.249) (50 GUIDs)**

1. 2001202200 - StandardMarketplaceMarudiaStorageList
2. 2001202202 - description slot

***

### Triggers

> **(2.001.202.250 - 2.001.202.299) (50 GUIDs)**
>
> `[Component] Triggers` (`LoH_triggers`) owns **progression only**. Session
> locking and session content stay with `[Shared] Session Based Regions`.

**Progression triggers — allocated 2026-11-22, revised the same day** (`2001202283`–`2001202292`):

| GUID | Name | Condition |
|---|---|---|
| 2001202292 | Marudia Koozh preview at 1 Uzhavar | `ConditionPlayerCounter` Uzhavar `2001202021` = 1, unhide only |
| 2001202283 | Uzhavar 50 | `ConditionPlayerCounter` Uzhavar `2001202021` = 50 |
| 2001202291 | Uzhavar 100 | `ConditionPlayerCounter` Uzhavar `2001202021` = 100 |
| 2001202284 | Uzhavar 200 | `ConditionPlayerCounter` Uzhavar `2001202021` = 200 |
| 2001202285 | Uzhavar 300 | `ConditionPlayerCounter` Uzhavar `2001202021` = 300 |
| 2001202286 | Vanigar entry | `ConditionPlayerCounter` Vanigar `2001202031` = 1 |
| 2001202287 | Vanigar 300 | `ConditionPlayerCounter` Vanigar `2001202031` = 300 |
| 2001202288 | Vanigar 600 | `ConditionPlayerCounter` Vanigar `2001202031` = 600 |
| 2001202289 | Vanigar 1000 | `ConditionPlayerCounter` Vanigar `2001202031` = 1000 |
| 2001202290 | Creative unlock-all, Marudia only | `ConditionActiveSession` `2001202000` + `ConditionIsCreativeMode` SubTrigger |

The schedule mirrors the vanilla New World pacing (50/100/200/300):

| Step | Unlocks (buildable) | Unhides (grey preview) |
|---|---|---|
| Entry (SBR `always_on_entry`) | Uzhavar tab `2001202150`, Sandhai `2001202102`, Uzhavar Residence `2001202104`, Godown I `2001202136`, Marudia Timber Chain `2001202171`, Timber Yard `2001202140`, Lumberjack `2001202141` | — |
| Uzhavar 1 | — | Koozh `2001202160` (by `2001202292`) |
| Uzhavar 50 | Koozh `2001202160` | Veshti `2001202161` |
| Uzhavar 100 | Veshti `2001202161` | Korai Paai `2001202162` |
| Uzhavar 200 | Korai Paai `2001202162`, Kallu `2001202163` | Therukoothu `2001202135` |
| Uzhavar 300 | Therukoothu `2001202135`, Vanigar Residence `2001202106` | — |
| Vanigar entry | Vanigar tab `2001202151`, Rice chain `2001202164` | Rotti `2001202165` |
| Vanigar 300 | Rotti `2001202165` | Angavastram `2001202166`, Olai Suvadi `2001202167` |
| Vanigar 600 | Angavastram `2001202166`, Olai Suvadi `2001202167` | Chappals `2001202168`, Vetrilai Pakku `2001202169`, Attar `2001202170` |
| Vanigar 1000 | Chappals `2001202168`, Vetrilai Pakku `2001202169`, Attar `2001202170` | — |
| Creative | all 18 | all 18 |

The entry baseline is **not** a trigger: SBR declares it in `always_on_entry` and unlocks it
directly. The triggers own only thresholds and previews. `2001202250`–`2001202258` are not
reused (saved trigger instances are keyed by GUID), and the retired
`2001202260`–`2001202281` block was the MenuGate emission.

**Save compatibility:** `2001202282`–`2001202285` existed in the first 2026-11-22 progression
build and were edited in place when the schedule changed. A save that registered them keeps the
old actions — the engine never updates a saved trigger instance from edited XML. Use a **fresh
save** to test this schedule. Before a public release, version the changed triggers with new
GUIDs; `2001202291` (100 Uzhavar) is the precedent.

The Koozh preview moved from the retired `2001202282` (`ConditionAlwaysTrue`, fired at load)
to a new GUID, `2001202292` (1 Uzhavar, fires in-session after SBR's restore), because
`2001202282` existed in saves. A new trigger GUID works in an existing save; the old
`2001202282` instance stays retired and is never reused.

***

### Island Paths

01 - data/panther/sessions/islands/pool/colony01/colony01_c_01/colony01_c_01.a7m

02 - data/taludas/sessions/islands/pool/colony01_expanded/moderate_l_09_colony01/moderate_l_09_colony01_river_01.a7m

03 - data/panther/sessions/islands/pool/colony01/colony01_l_03/colony01_l_03.a7m

04 - data/taludas/sessions/islands/pool/colony01_expanded/moderate_l_14_colony01/moderate_l_14_colony01_river_01.a7m

05 - data/panther/sessions/islands/pool/colony01/colony01_l_02/colony01_l_02.a7m

06 - data/panther/sessions/islands/pool/colony01/colony01_l_08/colony01_l_08.a7m

07 - data/taludas/sessions/islands/pool/colony01_expanded/moderate_l_03_colony01/moderate_l_03_colony01_river_01.a7m

08 - data/panther/sessions/islands/pool/colony01/colony01_m_03/colony01_m_03.a7m

09 - data/panther/sessions/islands/pool/colony01/colony01_l_06/colony01_l_06.a7m
