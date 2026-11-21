# LAND OF HARVESTS

> Design brief: `Docs/DESIGN.md` · Open work: `Docs/TODO.md` · State:
> `Docs/PROJECT-STATE.md` · Reskin record: `Docs/RESKIN-BAZAAR.md`.

## OVERVIEW

- **Mod Name: Land of Harvests** — mod ID `land_of_harvests`
- **Version: Alpha**
- **Region concept: Marudia** — a Tamil Nadu-inspired session inside the New
  World region (no unique region ID; it is a session).
- **Core concept:** a farming land for the Uzhavar and Vanigar tiers, with no
  mines, rich (but uneven) fertilities, and a Tamil Nadu identity carried by
  Pongal and festival culture.
- **Dependencies:** `Streets_Unified` (shared streets), `rice-newhorizons`
  (`[Shared] Rice` sub-mod, copied from New Horizons and credited), DLC06
  (Land of Lions) for the Bazaar-based model.

## CURRENT STATE (2026-11-16)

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
  the reverse); it owns no session trigger. The old `[Component] Triggers` is
  archived at `Archives/LoH-content-triggers-2026-11-21/`, and `LoH_menugate`
  at `Archives/LoH-menugate-2026-11-21/`.
- Character hats removed globally (invisible overlay meshes).
- Products, fertilities and all production chains below are **designed, not
  built**: the product includes are still disabled.

## DESIGN SUMMARY

Full detail, including open technical questions, is in `Docs/DESIGN.md`.

### Progression

- Old World start → worker tier + population threshold → build and complete an
  **expedition** → claim a Marudia island → Uzhavar → (all needs) → Vanigar.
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
| Soru (rice) | Paddy farm → Rice mill → Cooking house |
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
> Full table in `Docs/PRODUCTS-FERTILITIES.md`; old set archived 2026-11-16.

- 2001202060 - Koozh (supply)
- 2001202061 - Veshti (supply)
- 2001202062 - Paai (supply)
- 2001202063 - Kallu (happiness)
- 2001202064 - Soru (supply)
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

1. 1414007001 - Rice Fertility (provided by the `[Shared] Rice` sub-mod)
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
- 2001202116 - Cooking House (Soru)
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

***

### Construction Menu / Production Chains

> **(2.001.202.150 - 2.001.202.199) (50 GUIDs)**

1. 2001202150 - Uzhavar Construction Category
2. 2001202151 - Vanigar Construction Category

***

### Misc

> **(2.001.202.200 - 2.001.202.249) (50 GUIDs)**

1. 2001202200 - StandardMarketplaceMarudiaStorageList
2. 2001202202 - description slot

***

zzz

### Triggers

> **(2.001.202.250 - 2.001.202.299) (50 GUIDs)**
>
> Archived 2026-11-21 with `[Component] Triggers`: session content is now
> owned by `[Shared] Session Based Regions`. Numbers 6 onwards are the retired
> MenuGate allocations and are free.

1. 2001202250 - 100 Farmers unlocks
2. 2001202251 - free (was: Lock in New World, archived)
3. 2001202252 - free (was: Creative Unlock, archived)
4. 2001202253 - free (was: Unlock Land of Harvests in Marudia, moved to SBR)
5. 2001202254 - free (was: Lock Land of Harvests in New World, moved to SBR)
6. 2001202260 - Menu gate: hide base game in Marudia
7. 2001202261 - Menu gate: restore in New World
8. 2001202262 - Menu gate: restore in Old World
9. 2001202263 - Menu gate: restore in Enbesa
10. 2001202264 - Menu gate: restore in Arctic
11. 2001202265 - Menu gate: restore in Sunken Treasures
12. 2001202266 - Menu gate: creative restore in New World
13. 2001202267 - Menu gate: creative restore in Old World
14. 2001202268 - Menu gate: creative restore in Enbesa
15. 2001202269 - Menu gate: creative restore in Arctic
16. 2001202270 - Menu gate: creative restore in Sunken Treasures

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
