# The Golden Fibre / Iximil — FINAL content plan (2026-12-03)

**Status:** design only. No game XML, no SBR file, no population file and no menu was edited.
This document replaces `CONTENT-PLAN-2026-12-03.md`. It is the plan of record for the next
content batch.

**Inputs:** `HISTORICAL-RESEARCH-2026-12-03.md` (the historical basis),
`CONTENT-AUDIT-2026-12-03.md` (how vanilla/NH/RTO/LoH structure needs, chains and tabs),
and the owner rules below.

---

## Decisions applied 2026-12-03

The owner settled the open questions. These five decisions are authoritative and replace the
earlier reuse, import-only and optional-breadth wording wherever they conflict.

1. **Sisal Rope and Copal Incense stay Iximil's own unique goods.** `Sisal Rope
   (2001204051)` and `Copal Incense (2001204057)` keep their GUIDs and their names. The
   shared-mod `Ropes (1500010825)` and `Incense (1440306)` are not reused, and neither
   `ropes-jakob` nor `incense-newhorizons` becomes a dependency.
2. **Mezcal and Jalea are reused vanilla products with local recipes.** `Mezcal (6600)` is
   made as a cane spirit; `Jalea (5381)` as a fruit/maize preserve. Both keep their vanilla
   product IDs.
3. **Lean build.** There is no Culture tab, no sailing shipyard, no Post Office or School,
   and no Baled Fibre or Sacks chain.
4. **Perfume moves to tier-3 lifestyle, import-only.** `Perfume (5388)` keeps Comerciante at
   31 need rows, split 12 basic / 10 lifestyle at tier 3.
5. **Cured Tobacco Leaf is removed.** With Cigars import-only and Baled Fibre and Sacks
   dropped, cured leaf has no consumer. `Tobacco Farm (2001204172)` and `Curing House
   (2001204173)` go with it.

Retained for the owner: the intermediate categories and the map fertility placement (§8).

---

**Owner rules — authoritative, in order:**

1. Historical accuracy first. Goods, intermediates and chains follow the Yucatán 1850–1900
   research; no random products.
2. Lifestyle goods may be imported. Chocolate, Coffee, Cigars, Rum and Beer are named as
   importable. Everything else — basic, luxury, service, and any good consumed as one of
   them — must be made locally with a real chain.
3. Full chains: no single-stage production. Add the historical middle goods (nixtamal/masa,
   henequén fibre, cotton thread, resin/latex, cane juice, cured leaf, etc.) so most goods
   have two or three stages, with multi-input where the research supports it.
4. Compatibility: a vanilla good must reuse its own GUID. A shared-mod product is reused only
   where the owner has said so; Iximil keeps `Sisal Rope (2001204051)` and `Copal Incense
   (2001204057)` as its own unique goods (decision 1).
5. Remove the import-fed local factories for Chocolate, Coffee, Rum, Cigars and Beer; those
   goods become import-only.
6. Keep the luxury ladder 2 / 4 / 6 and the shipped unlock order. Do not change lifestyle
   unlock numbers.
7. GUID allocation: the owner approved extending Buildables with buildings
   `2001204600`–`2001204606`. All new assets stay inside the Iximil band
   `2001204000`–`2001204999`.

**Counts used below** are read from the three population files and the current buildables:

| File | Rows | Basic¹ | Luxury | Service | Lifestyle |
|---|---|---|---|---|---|
| `milpero.include.xml` | 18 | 6 | 2 | 1 | 9 |
| `henequenero.include.xml` | 25 | 10 | 4 | 2 | 9 |
| `comerciante.include.xml` | 31 | 13 | 6 | 3 | 9 |

¹ includes the market building row. **CONFIRMED** — top-level `<Item>` count in each
`PopulationLevel7/PopulationInputs`. These are the current splits; after decision 4 the
Comerciante split is 12 basic / 10 lifestyle, still 31 rows.

---

## 1. Historical classification

"Local" means made in Yucatán; "imported" means brought in by sea. The chain column is the
raw → intermediate(s) → finished sequence from the research. The last column is where Iximil
stands today.

| Good | Local / imported | Historical chain stages | Current Iximil status |
|---|---|---|---|
| Henequén leaf (penca) | Local | plant → 5–7 yr → 12 leaves cut 4×/yr → spines removed → bundles → tramway | Folded into the plantation's fibre output. **GAP** (no leaf stage). |
| Henequén fibre | Local | leaf → mechanical rasper → wet fibre → sun-dry → brush, grade | Raw output of Henequén Plantation (`Henequén Fibre (2001204050)`). **Depth 1.** |
| Baled fibre | Local, exported | dried fibre → hydraulic press → 350–450 lb bales | Not planned (lean cut, decision 3). |
| Rope and cordage | Local | fibre → spinning → ropewalk → rope | `Sisal Rope (2001204051)`, Iximil unique (decision 1), depth 2. |
| Binder twine | Imported (US mills) | fibre → US mills → twine | None; not consumed. |
| Sacks (costales) | Local (jute imported) | fibre → coarse cloth → sewn sacks | Not planned (lean cut, decision 3). |
| Hammocks | Local | fibre or cotton → loom → net → cords | `Hammock (2001204052)`, depth 3, 2-input. **OK.** |
| Matting / coarse cloth | Local | fibre → coarse weave → mats, bags | `Sisal Cloth (2001204053)`, depth 2. **Thin.** |
| Maize | Local | milpa → dried ear → shelled grain | `Maize Farm (2001204131)` → corn (`120034`). **Raw, OK.** |
| Nixtamal / masa | Local | grain → limewater steep → wash → grind → dough | None. **GAP.** |
| Tortillas | Local | masa → patted → comal | `Tortillas (2001204054)`, depth 2 (Tortillería ← Maize). **Missing masa + lime.** |
| Atole | Local | masa → simmer → sweeten | `Atole (25131)`, depth 2 (Kitchen ← Maize). **Missing masa.** |
| Beans | Local | milpa → dried seed → soak, boil | `Beans (2001204061)`, raw farm. **OK.** |
| Squash | Local | milpa → fruit; seeds roasted | `Squash (2001204062)`, raw farm. **OK.** |
| Chilli, tomato, plantain, sweet potato, cassava | Local | garden / milpa → fruit or tuber | None (no need rows). **Out of core.** |
| Fish, salt | Local | coast → catch / salina → salt | None. **Optional.** |
| Honey (Melipona) | Local | hive → harvest → strain | `Honey (114370)` from `Apiary (2001204135)`. **Raw, OK.** |
| Cacao | Imported raw | pod → beans → ferment → dry → bag | None; cocoa (`1010254`) imported. |
| Chocolate | Imported (owner-named) | beans → roast → winnow → grind → paste | Local import-fed workshop, depth 1. **REMOVE factory → import-only.** |
| Coffee | Imported (owner-named) | cherry → pulp → ferment → wash → dry → roast | Local import-fed roastery, depth 1. **REMOVE → import-only.** |
| Sugar cane | Local (east/south) | plant → cut → trapiche → juice | None. **GAP.** |
| Cane juice | Local | cane → trapiche crush → juice | None. **GAP.** |
| Piloncillo / panela | Local | juice → clarify → boil → cone moulds | None. **Optional.** |
| Rum / aguardiente | Imported (owner-named) | juice/molasses → ferment → distill | Local import-fed distillery, depth 1. **REMOVE → import-only.** |
| Tobacco | Local (Valladolid) | seedbed → transplant → leaf → air-cure 4–8 wk → ferment | None; no consumer after the cured-leaf removal (decision 5). |
| Cured tobacco leaf | Local | leaf → sort → cure → ferment | Removed — no consumer (decision 5). |
| Cigars | Imported (owner-named) | cured leaf → sort → roll → age | Local import-fed cigar factory, depth 1. **REMOVE → import-only.** |
| Vanilla | Imported (Papantla) | vine → pollinate → kill → sweat → dry | None. **Import if needed.** |
| Copal incense | Local | Protium tree → bark cuts → resin → harden → burn | `Copal Incense (2001204057)`, Iximil unique (decision 1); depth 2 after the Copal Workshop. |
| Chicle | Local | sapodilla trunk → cuts → latex → boil → blocks | `Chicle Gum (2001204058)` straight from the grove, depth 1. **GAP.** |
| Chewing gum | Imported (US) | chicle blocks → US factories → gum | Named as `Chicle Gum`; local chicle-block compromise. |
| Timber | Local, exported | forest → fell → saw → planks | `Timber chain (2001204167)`, depth 2. **OK.** |
| Limestone | Local | quarry → broken stone | `Limestone (2001204060)`, raw. **OK.** |
| Quicklime / lime | Local | limestone → kiln 900–1000 °C | `Lime (2001204056)`, depth 2. **OK.** |
| Slaked lime, mortar, plaster | Local | quicklime + water → slaked → sand → mortar | None. **Optional.** |
| Cotton | Local and imported | harvest → gin → card → spin → weave | `Cotton Farm (2001204132)` → cotton (`1010253`). **Raw, OK.** |
| Cotton thread | Local | cotton → gin → card → spin | None. **GAP.** |
| Manta cloth | Local coarse; fine imported | cotton → spin → backstrap/treadle loom | `Manta (2001204055)`, depth 2 (Loom ← Cotton). **Missing thread.** |
| Ponchos | Local (basic need) | cotton → spin → weave | Imported finished good. **GAP.** |
| Burrito | Local (basic need) | maize → masa → fill (beans/meat) → roll | Imported finished good. **GAP.** |
| Mezcal | Compromise (basic need) | cane → juice → ferment → distill | Reused vanilla `Mezcal (6600)` with a local cane-spirit recipe (decision 2). |
| Jalea | Compromise (basic need) | fruit/maize → cook → set | Reused vanilla `Jalea (5381)` with a local fruit/maize preserve recipe (decision 2). |
| Perfume | Imported (owner/history) | imported essence → bottle | Tier-3 lifestyle, import-only (decision 4). |

---

## 2. Compatibility audit — existing matches and decisions

Every source named in rule 4 was searched: vanilla `assets.xml`; Land of Harvests; New
Horizons; Return to the Orient and its `shared_products/`; the Satanoy shared repo
`Projects/Team/New-Venture-to-Liyandra` (every `[Product] Shared_*` and the other shared
product folders); and every `sharedproduct_*` / `shared_products` folder under `Mod-Library`
(Taludas, Jakob, Kurila, Lion053 and others).

### 2.1 Matches found

| Good | Match found | GUID | Provider | Decision |
|---|---|---|---|---|
| Honey | Honey (vanilla) | `Honey (114370)` | vanilla Enbesa | **Reuse vanilla** — already produced by `Apiary (2001204135)`. The Taludas shared Honey (`1440218`) is a duplicate and is not used. |
| Sugar Cane | Sugar Cane (vanilla) | `Sugar Cane (1010251)` + `Sugar Cane Fertility (1010573)` | vanilla | **Reuse vanilla** — farm output and fertility, no copy. |
| Tobacco | Tobacco (vanilla) | `Tobacco (1010252)` + `Tobacco Fertility (1010577)` | vanilla | **No farm planned** — the only consumer, Cured Tobacco Leaf, is removed. The vanilla product and fertility stay available if the owner reverses decision 5. |
| Corn, Cotton | vanilla | `corn (120034)`, `cotton (1010253)` | vanilla | **Reuse** — already the Iximil farms' outputs. |
| Burrito, Ponchos, Mezcal, Jalea, Atole | vanilla | `120035`, `120043`, `6600`, `5381`, `25131` | vanilla | **Reuse** — local producers added; GUID unchanged. |
| Chocolate, Coffee, Cigars, Rum, Beer, Champagne, Jewelry, Glasses, Scriptures, Cinnamon | vanilla | `1010258`, `120032`, `1010259`, `1010257`, `1010214`, `120016`, `1010250`, `120030`, `117698`, `133093` | vanilla | **Reuse** — import-only; no local producer. |
| Perfume | vanilla | `Perfume (5388)` | vanilla | **Reuse** — import-only, tier-3 lifestyle (decision 4). |

### 2.2 Near-matches considered and rejected

| Good | Near-match | GUID | Why rejected |
|---|---|---|---|
| Cotton Thread | Strings (Cotton) | `Strings (1440231)` | Instrument string, not weaving thread; mined from `shared_goods_strings` (Taubenangriff/Hier0nimus). |
| Cotton Thread | Sewing Thread | `Sewing Thread (1500020010)` | Thread for sewing machines, not yarn; `sewing_thread_kurila`. |
| Copal Resin | Gum Arabic | `Gum Arabic (1416000002)` | Different resin (acacia), different chain. |
| Copal Resin | Shellac | `Shellac (1416000003)` | Insect lac, processed intermediate, different good. |
| Chicle Latex | Raw Lac | `Raw Lac (1416000000)` | Lac insect resin, not sapodilla latex. |
| Lime | Stucco | `Stucco (1416000162)` | Plaster product, not quicklime. |

### 2.3 No match — new unique products

`Henequén Leaf`, `Henequén Fibre`, `Masa`, `Cotton Thread`, `Copal Resin`, `Chicle Latex`,
`Cane Juice`, `Tortillas`, `Manta`, `Hammock`, `Sisal Cloth`,
`Limestone`, `Lime`, `Beans`, `Squash`, `Chicle Gum`, `Balché`. **CONFIRMED** — searched the
six sources named above; none carries these goods.

`Sisal Rope (2001204051)` and `Copal Incense (2001204057)` matched only shared-mod products
(`Ropes (1500010825)`, `Incense (1440306)`). By decision 1 they stay Iximil's own unique goods
and use no shared provider, so both are removed from the reuse table.

Land of Harvests carries `Leather (2001202082)`, `Linen Fibres (2001202081)` and other
Tamil goods, with no overlap. Return to the Orient's `shared_products/` holds candied dates,
pistachios, spiced tea, pomegranate juice and turbans, with no overlap. **CONFIRMED** — the
two product asset files.

---

## 3. Final goods list

### 3.1 New Iximil products (6)

| Good | GUID | Category | Made from | Consumed by |
|---|---|---|---|---|
| Henequén Leaf | `2001204063` | 11702 Resource | Henequén Plantation (fertility) | Rasping Mill |
| Masa | `2001204064` | 11703 Intermediate | Maize + Lime | Tortillería, Atole Kitchen, Burrito Maker |
| Cotton Thread | `2001204065` | 11703 Intermediate | Cotton | Manta Loom, Poncho Maker, Hammock Workshop |
| Copal Resin | `2001204066` | 11702 Resource | Copal Grove (fertility) | Copal Workshop |
| Chicle Latex | `2001204067` | 11702 Resource | Sapadilla Grove (fertility) | Chicle Works |
| Cane Juice | `2001204068` | 11703 Intermediate | Sugar Cane | Mezcal Distillery |

### 3.2 Existing Iximil products (kept)

`Henequén Fibre (2001204050)` 11702 · `Sisal Rope (2001204051)` 11703 · `Hammock
(2001204052)` 11704 · `Sisal Cloth (2001204053)` 11704 · `Tortillas (2001204054)` 11704 ·
`Manta (2001204055)` 11704 · `Lime (2001204056)` 11704 · `Copal Incense (2001204057)` 11705 ·
`Chicle Gum (2001204058)` 11705 · `Balché (2001204059)` 11705 · `Limestone (2001204060)`
11703 · `Beans (2001204061)` 11702 · `Squash (2001204062)` 11702.

### 3.3 Nothing retired

`Sisal Rope (2001204051)` and `Copal Incense (2001204057)` keep their GUIDs, names and
categories; no shared product is substituted (decision 1). **CONFIRMED** — both GUIDs resolve
in the mod tree and neither is a vanilla index entry.

### 3.4 Reused vanilla / shared goods

Local producers: `Burrito (120035)`, `Ponchos (120043)`, `Mezcal (6600)`, `Jalea (5381)`,
`Atole (25131)`; raws `corn (120034)`, `cotton (1010253)`, `sugar cane (1010251)`, `honey
(114370)`. Tobacco is not used after decision 5.

Import-only (no local producer): `Chocolate (1010258)`, `Coffee (120032)`, `Cigars
(1010259)`, `Rum (1010257)`, `Beer (1010214)`, `Champagne (120016)`,
`Jewelry (1010250)`, `Glasses (120030)`, `Scriptures (117698)`, `Cinnamon (133093)`, and
`Perfume (5388)` (tier-3 lifestyle, decision 4).

No shared-mod product is reused: `Sisal Rope (2001204051)` and `Copal Incense (2001204057)`
stay Iximil's own (decision 1).

### 3.5 Fertilities

Reused vanilla, no copies: `Henequén (2001204250)`, `Copal (2001204251)`, `Sapadilla
(2001204252)`, `Sugar Cane (1010573)`, `Tobacco (1010577)`, `Corn (120038)`, `Cotton
(1010576)`.

---

## 4. Final chains

Nineteen chains. Every one is at least two stages; none is a bare factory. Depth is 1 + the
highest `TierN`. "Multi" marks fan-in ≥ 2.

**Depth distribution:** 8 chains at depth 2, 7 at depth 3, 4 at depth 4. Six chains have
fan-in ≥ 2 (Hammock, Masa, Atole, Burrito, Mezcal, Jalea).

| # | Chain (GUID) | Sequence (raw → … → finished) | Outputs | Stages | Multi | Tab | Unlock |
|---|---|---|---|---|---|---|---|
| 1 | Henequén Fibre chain (2001204140) | Henequén Plantation (2001204120) → Rasping Mill (2001204600) | Henequén Leaf → Fibre (2001204050) | 2 | — | Materials | entry |
| 2 | Sisal Rope chain (2001204141) | Plantation → Rasping Mill → Rope Walk (2001204121) | Fibre → Sisal Rope (2001204051) | 3 | — | Needs | entry |
| 3 | Hammock chain (2001204142) | Plantation → Rasping → Rope Walk **+** Cotton Farm (2001204132) → Spinning Mill (2001204602) → Hammock Workshop (2001204122) | Sisal Rope + Cotton Thread → Hammock (2001204052) | 4 | 2 | Needs | entry |
| 4 | Sisal Cloth chain (2001204143) | Plantation → Rasping → Sisal Loom (2001204123) | Fibre → Sisal Cloth (2001204053) | 3 | — | Needs | T2 |
| 5 | Masa chain (2001204174) | Maize Farm (2001204131) + Limestone Quarry (2001204126) → Lime Kiln (2001204127) → Nixtamal Mill (2001204601) | Corn + Lime → Masa (2001204064) | 3 | 2 | Needs | entry |
| 6 | Tortillas chain (2001204144) | Maize + Limestone → Lime Kiln → Nixtamal → Tortillería (2001204124) | Masa → Tortillas (2001204054) | 4 | — | Needs | entry |
| 7 | Atole chain (2001204155) | Nixtamal Mill **+** Apiary (2001204135) → Atole Kitchen (2001204137) | Masa + Honey → Atole (25131) | 4 | 2 | Needs | T2 |
| 8 | Burrito chain (2001204176) | Nixtamal Mill **+** Bean Farm (2001204133) → Burrito Maker (2001204603) | Masa + Beans → Burrito (120035) | 4 | 2 | Needs | T2 |
| 9 | Cotton Thread chain (2001204175) | Cotton Farm → Spinning Mill (2001204602) | Cotton → Cotton Thread (2001204065) | 2 | — | Needs | entry |
| 10 | Manta chain (2001204145) | Cotton Farm → Spinning Mill → Manta Loom (2001204125) | Thread → Manta (2001204055) | 3 | — | Needs | entry |
| 11 | Ponchos chain (2001204177) | Cotton Farm → Spinning Mill → Poncho Maker (2001204604) | Thread → Ponchos (120043) | 3 | — | Needs | T2 |
| 12 | Lime chain (2001204147) | Limestone Quarry (2001204126) → Lime Kiln (2001204127) | Limestone → Lime (2001204056) | 2 | — | Needs | entry |
| 13 | Copal chain (2001204148) | Copal Grove (2001204128) → Copal Workshop (2001204170) | Copal Resin → Copal Incense (2001204057) | 2 | — | Needs | entry |
| 14 | Chicle chain (2001204149) | Sapadilla Grove (2001204129) → Chicle Works (2001204171) | Chicle Latex → Chicle Gum (2001204058) | 2 | — | Needs | T2 |
| 15 | Balché chain (2001204150) | Apiary (2001204135) → Balché Brewery (2001204130) | Honey → Balché (2001204059) | 2 | — | Comerciante | 1000 Henequenero |
| 16 | Cane Juice chain (2001204178) | Sugar Cane Farm (2001204605) → Trapiche (2001204606) | Sugar Cane → Cane Juice (2001204068) | 2 | — | Needs | T3 |
| 17 | Mezcal chain (2001204117) | Sugar Cane Farm → Trapiche **+** Lime Kiln → Mezcal Distillery (2001204168) | Cane Juice + Lime → Mezcal (6600) | 3 | 2 | Comerciante | T3 |
| 18 | Jalea chain (2001204118) | Squash Farm (2001204134) **+** Apiary **+** Limestone → Lime Kiln → Jalea Kitchen (2001204169) | Squash + Honey + Lime → Jalea (5381) | 3 | 3 | Comerciante | T3 |
| 19 | Timber chain (2001204167) | Lumberjack (2001204165) → Timber Yard (2001204166) | Wood → Timber (1010196) | 2 | — | Materials | entry |

**Raw buildings** (listed directly, the vanilla fish shape, not chains): `Henequén
Plantation (2001204120)`, `Limestone Quarry (2001204126)`, `Maize Farm (2001204131)`,
`Cotton Farm (2001204132)`, `Bean Farm (2001204133)`, `Squash Farm (2001204134)`, `Apiary
(2001204135)`, `Sugar Cane Farm (2001204605)`.

**Removed chains** (import-only goods): Chocolate (`2001204154`), Coffee (`2001204156`), Rum
(`2001204157`), Cigars (`2001204158`), Beer (`2001204159`). **Removed for no consumer:**
Cured Tobacco Leaf (`2001204119`, decision 5), with `Tobacco Farm (2001204172)` and `Curing
House (2001204173)`. **Not planned:** Baled Fibre and Sacks (decision 3). **Unwrapped raw
chains** (replaced by the building leaf): Limestone (`2001204146`), Beans (`2001204151`),
Squash (`2001204152`), Honey (`2001204153`).

---

## 5. Construction tab map

Final leaf counts against the audit's vanilla New World and New Horizons counts.

| Tab | Final leaves | Final count | Vanilla NW | NH |
|---|---|---|---|---|
| Milpero (T1) | Marketplace, Milpero Hut, Warehouse, Timber chain, Tortillas, Manta, Hammock, Copal, Lime, Bean Farm, Squash Farm, Apiary, Chapel, Small Harbour (4) | 17 | 27 | 25 |
| Henequenero (T2) | Town Hall, Hospital, Trade Union, Fire, Police, Ballcourt, Big Harbour (3), Sisal Cloth, Chicle, Atole, Burrito, Ponchos | 14 | 50 | 40 |
| Comerciante (T3) | Teatro, Balché, Mezcal, Jalea | 4 | 24 | 23 (Industrial) |
| Materials | Timber, Henequén Fibre, Maize Farm, Cotton Farm, Sugar Cane Farm, Bean Farm, Squash Farm, Apiary, Limestone Quarry | 9 | 12 | 6 |
| City | Hut, Marketplace, Warehouse, Trade Union, Town Hall | 5 | 33 | 15 |
| Public Services | Fire, Police, Chapel, Hospital, Ballcourt, Teatro | 6 | 14 | — |
| Needs | Sisal Rope, Hammock, Sisal Cloth, Tortillas, Manta, Lime, Copal, Chicle, Balché, Atole, Masa, Cotton Thread, Burrito, Ponchos, Cane Juice, Mezcal, Jalea | 17 | 30 | 10 |
| Harbour | Quay, Depot, Harbourmaster, Pier, Big Quay, Big Depot, Commuter Pier | 7 | 23 | 17 |

**CONFIRMED** for the vanilla/NH columns — audit §6.2 and §9.1. The final counts are the plan's
design, not yet rendered.

The Comerciante tab grows from 3 to 4; Needs from 13 to 17; Materials goes from 10 to 9 with
the Tobacco Farm removed. City, Public Services and Harbour are unchanged in the core.
Decision 3 means no Culture tab is created, so Culture has no row here.

---

## 6. Needs update

The total rows stay 18 / 25 / 31. The only row-level change is the Perfume move; there is no
shared-GUID swap, because rope and incense stay Iximil's own (decision 1). No unlock number
changes.

### Milpero (18)

| Change | Detail |
|---|---|
| Local producers deepen | Tortillas, Manta, Hammock, Beans, Squash, Copal, Lime — producer chain only; need rows unchanged. |
| Copal row GUID | Stays `Copal Incense (2001204057)` (decision 1); no shared product. |
| Chocolate row | Stays luxury; local factory removed; supplied by import. |
| Coffee / Rum / Beer | Stay lifestyle; local factories removed; supplied by import. |
| Perfume | Already lifestyle; unchanged. |

### Henequenero (25)

| Change | Detail |
|---|---|
| Burrito, Ponchos | Now local chains; rows stay basic (GUID unchanged). |
| Atole, Sisal Cloth, Chicle, Honey | Local; rows unchanged. |
| Chocolate | Stays luxury; import-only. |
| Coffee / Rum / Beer | Stay lifestyle; import-only. |
| Perfume | Lifestyle; unchanged. |

### Comerciante (31)

| Change | Detail |
|---|---|
| Mezcal, Jalea | Now local chains; rows stay basic (GUID unchanged). |
| Perfume | **Moved from basic to lifestyle (decision 4).** Basic 13 → 12, lifestyle 9 → 10; total 31. T3 unlock 2700 (the vanilla Artisan perfume value). |
| Cigars | Stays luxury; local factory removed; import-only. |
| Chocolate | Stays luxury; import-only. |
| Copal row GUID | Stays `Copal Incense (2001204057)` (decision 1). |

The luxury ladder stays 2 / 4 / 6: Milpero `Copal, Chocolate`; Henequenero `+Chicle, Honey`;
Comerciante `+Balché, Cigars`. **CONFIRMED** — current rows in the three include files.

---

## 7. GUID allocation and collision scan

### 7.1 Collision scan (current tree)

A grep of every `2001204xxx` in `TheGoldenFibre/**/*.xml` returns these used ranges:

`4000–4005`, `4010–4013`, `4020–4022`, `4025–4027`, `4050–4062`, `4100–4116`, `4120–4167`,
`4179–4189`, `4219–4230`, `4250–4252`, `4270–4273`, `4279–4286`, `4321–4372`, `4400–4425`,
`4480–4493`, `4500–4513`, `4520–4523`, `4530–4538`, `4900`, `4929`, `4999`.

Free ranges this plan uses: `4063–4099` (products), `4117–4119`, `4168–4178` (buildables),
`4373–4399` (descriptions), `4600–4606` (owner-approved buildings). None of the allocated
GUIDs below appears in the scan. After the lean cut, `4119`, `4172` and `4173` stay free.
**CONFIRMED** — mod-tree grep, 2026-12-03.

### 7.2 Allocation

| Asset | GUID | Type | Slice |
|---|---|---|---|
| Henequén Leaf | `2001204063` | Product | products |
| Masa | `2001204064` | Product | products |
| Cotton Thread | `2001204065` | Product | products |
| Copal Resin | `2001204066` | Product | products |
| Chicle Latex | `2001204067` | Product | products |
| Cane Juice | `2001204068` | Product | products |
| Rasping Mill | `2001204600` | FactoryBuilding7 | approved block |
| Nixtamal Mill | `2001204601` | FactoryBuilding7 | approved block |
| Spinning Mill | `2001204602` | FactoryBuilding7 | approved block |
| Burrito Maker | `2001204603` | FactoryBuilding7 | approved block |
| Poncho Maker | `2001204604` | FactoryBuilding7 | approved block |
| Sugar Cane Farm | `2001204605` | FarmBuilding | approved block |
| Trapiche | `2001204606` | FactoryBuilding7 | approved block |
| Mezcal Distillery | `2001204168` | FactoryBuilding7 | free buildables |
| Jalea Kitchen | `2001204169` | FactoryBuilding7 | free buildables |
| Copal Workshop | `2001204170` | FactoryBuilding7 | free buildables |
| Chicle Works | `2001204171` | FactoryBuilding7 | free buildables |
| Masa chain | `2001204174` | ProductionChain | free buildables |
| Cotton Thread chain | `2001204175` | ProductionChain | free buildables |
| Burrito chain | `2001204176` | ProductionChain | free buildables |
| Ponchos chain | `2001204177` | ProductionChain | free buildables |
| Cane Juice chain | `2001204178` | ProductionChain | free buildables |
| Mezcal chain | `2001204117` | ProductionChain | free buildables |
| Jalea chain | `2001204118` | ProductionChain | free buildables |
| 11 building descriptions | `2001204373`–`2001204383` | InfoDescription | descriptions |

### 7.3 Demand vs free space

| Slice | Free slots | Used | Left |
|---|---|---|---|
| Products `4063–4099` | 37 | 6 | 31 |
| Buildables `4117–4119` + `4168–4178` + `4600–4606` | 21 | 18 | 3 |
| Descriptions `4373–4399` | 27 | 11 | 16 |
| Fertilities `4253–4269` | 17 | 0 (vanilla reused) | 17 |

The lean plan needs **no extension beyond the owner-approved `4600–4606` block**, and it
leaves three spare Buildables slots: `4119`, `4172` and `4173`. Total new GUID demand is 35
(6 products, 11 buildings, 7 chains, 11 descriptions).

### 7.4 Lists and dependencies

- Add the six new products to `120055`. `Sisal Rope (2001204051)` and `Copal Incense
  (2001204057)` are already Iximil products and stay as they are.
- Add the new products to the correct classification lists: `502038` (agricultural) for the
  raws, `502044` (intermediate) for masa/thread/latex/juice.
- Add no shared dependency: decision 1 means no `ropes-jakob` and no `incense-newhorizons` in
  `ModDependencies` or `LoadAfterIds`.
- Remove the five import-fed factories from the menus, triggers and workforce lists, and
  update the two unlock triggers so they no longer name `4156`, `4157`, `4158`, `4159`.

---

## 8. Open decisions for the owner

Only two remain (decision 6). Shared reuse, Mezcal/Jalea, Cured Tobacco Leaf, Perfume and
optional breadth are settled in **Decisions applied 2026-12-03** above.

1. **Intermediate categories.** `Copal Resin` / `Chicle Latex` / `Henequén Leaf` are proposed
   as 11702 Resource (farm outputs); `Masa` / `Cotton Thread` / `Cane Juice` as 11703
   Intermediate. Confirm or move.
2. **Map fertilities.** `Sugar Cane Fertility (1010573)` and `Tobacco Fertility (1010577)` are
   placed on the Iximil map in the map editor, not XML. With the Tobacco Farm removed, only
   the Sugar Cane fertility has a chain behind it; the owner decides whether Tobacco is
   placed anyway.

---

## 9. Risks and UNVERIFIED items

| Item | Label | Why / what settles it |
|---|---|---|
| Chain depth and fan-in describe the infotip graph, not build order | **CONFIRMED** | Audit §3.3; vanilla cross-region chains. |
| `Sisal Rope (2001204051)` and `Copal Incense (2001204057)` carry no shared dependency | **CONFIRMED** | Decision 1; both are Iximil products, and no `ropes-jakob` / `incense-newhorizons` reference is added. |
| No local tobacco chain ships after the lean cut | **CONFIRMED** | Decision 5; `Tobacco Farm (2001204172)` and `Curing House (2001204173)` are removed. |
| New factories for shared/vanilla products must set `IsMainFactory` 0 | **CONFIRMED** | HARD-RULES §1.12; no gate reads it. Check every new factory by hand. |
| Sugar Cane and Tobacco fertilities will appear on the map | **UNVERIFIED** | The custom map must place `1010573` and `1010577`; not checked. |
| The unwrapped raw buildings render and unlock correctly | **LIKELY** | Vanilla lists raw farms directly (G2); Iximil has not been launched. |
| The Comerciante tab at 4 leaves reads as finished | **GUESS** | Aesthetic judgement; only a render settles it. |
| Gate coverage for products above `2001202082` | **CONFIRMED blind spot** | HARD-RULES §6b; every new product above 2082 must be checked by hand. |
| No game launch was performed | **UNVERIFIED** | All checks in this document are offline reads. |

**What this plan does not do:** it does not edit any game XML, population, menu, SBR file or
`modinfo.json`. It does not allocate GUIDs outside `2001204000`–`2001204999`, and it adds no
shared-mod dependency. It does not change the luxury ladder or any existing lifestyle unlock
number.

---

## 10. Comerciante expansion 2026-12-04

**Status:** design only. No game XML, no population file, no construction menu and no SBR file
was edited. This section answers one question: **what did a wealthy henequén-era Yucatán town
actually gain at the top tier, and which of it can Iximil ship without inventing art or a new
system?**

**Inputs:** `HISTORICAL-RESEARCH-2026-12-03.md` and this file's sections 1–9. Civic history is
not in the research brief, so every civic date below carries its own label.

**Current state:** the Comerciante tab `2001204182` holds four leaves — the Teatro
`2001204116`, the Balché chain `2001204150`, the Mezcal chain `2001204117` and the Jalea chain
`2001204118`. Vanilla's Artista tab `5466` holds 24 leaves. The target is 12–16 total; this
section adds 12, for 16. **CONFIRMED** — `[Component] Buildables/data/panther/
construction_menus/assets.include.xml:159-197`; audit §6.2.

### 10.1 What the top tier gains

The henequén boom did not enrich the whole peninsula. It enriched a Mérida merchant-hacendado
class, and that class spent its money on the civic furniture of a late-19th-century city: a
bank that discounted the coming harvest, a school, a post office and telegraph, a covered
market, a theatre (already shipped), a hospital, gas and then electric light, mule trams, and
the railway to Progreso. Underneath that, the town still bought local craft goods — huaraches,
sombreros, candles, pottery, saddlery — and ate a Yucatecan cuisine built on achiote and
piloncillo. The imported luxuries (furniture, pianos, European clothes, perfume, jewelry,
cigars, coffee, chocolate) stayed imported, which is the owner's rule and the research's
finding.

The design criterion is therefore narrow: **a leaf must either be a civic service the
henequén elite actually paid for, or a local craft whose raw material Iximil already has or
can grow.** Anything that needs a new art pipeline, a new game system, or a mythologised
pre-Columbian past is out.

### 10.2 Civic candidate verification

Every building suggested in the brief was checked against the vanilla corpus for a template
and a model, and against the period. `service_03 (Bank) (1010365)` and
`service_02 (School) (1010360)` are Old World models; the New World has only Marketplace,
Chapel and Boxing Arena public-service models (`service_colony01_01/02/03`).

| Candidate | Historical fit | Vanilla precedent | Verdict |
|---|---|---|---|
| Bank | Banco de Yucatán, Mérida, 1869, discounted the harvest; **LIKELY** | `service_03 (Bank) (1010365)`, product `bank (1010356)` | **Include.** OW model in the New World; render check. |
| School | Public instruction expanded in Yucatán from the 1870s; **LIKELY** | `service_02 (School) (1010360)`, product `school (1010351)` | **Include.** Reverses decision 3. |
| University | The modern Universidad de Yucatán is 1922, outside the window; **LIKELY** | `service_07 (University) (1010362)`, product `university (1010353)` | **Reject.** School covers the civic need; the university is anachronistic. |
| Post Office | Correos tied to Progreso (customs 1844) and the Mérida–Progreso rail (1879); **LIKELY** | `post office standalone Colony01 (3761)`, product `Local Mail (535)` | **Include.** Reverses decision 3; Colony01 model exists. |
| Railway station | Mérida–Progreso line opened 1879; **CONFIRMED** in the research brief | No buildable station or train building in Anno 1800 | **Reject for now.** Needs new art and a system; not an XML-only leaf. |
| Market hall | Mérida's covered market (Mercado Grande / Lucas de Gálvez); **LIKELY** | `Market (1010372)`, product `market (120020)` | **Include** as a larger-radius market; no new service row. |
| Museum | A cabinet of antiquities existed, but no mass civic museum; **UNVERIFIED** | `culture_colony01_02 (Museum) (102283)` | **Reject.** Culture tab is excluded and museum modules are a separate build risk. |
| Botanical garden | No period civic botanical garden in Mérida; **UNVERIFIED** | `colony01_culture_03 (Botanical Garden) (114141)` | **Reject.** Same reasons. |
| Fountain / monument | Paseo de Montejo (1888) had monuments; **LIKELY** | Ornaments only | **Reject.** Owner's rule: no ornaments. |
| Newspaper | Mérida had period newspapers; **LIKELY** | No newspaper building; the newspaper is an article system | **Reject.** No building precedent, no product. |
| Telephone exchange | Telephone arrival in Mérida is **UNVERIFIED** | None | **Reject.** No precedent and no verified history. |
| Electricity plant | Electric lighting reached Mérida in the 1890s; **LIKELY** | `Colony01 electricity_02 (Oil Power Plant) (5164)` | **Reject for now.** No Iximil factory is electrifiable, so the plant has no function. |
| Tram depot | Mule trams ran from the 1880s; **LIKELY** | None | **Reject.** No vehicle or track system in 1800. |
| Hospital / sanatorium | Henequén wealth paid for hospital care; Hospital O'Horán opened 1906, just past the window; **LIKELY** | `institution_colony01_03 (Hospital) (101276)`, `CityInstitutionBuilding` | **Include** as a Sanatorium; no new need row. |

The four civic leaves that survive are therefore **Bank, School, Post Office and Sanatorium**,
with **Market Hall** as the fifth civic leaf and the twelfth new leaf. School and Post Office
are the two that reverse decision 3; the owner must say yes to both or the design falls back to
the optional pottery and saddlery leaves in §10.3.

### 10.3 Craft and luxury candidate verification

The research brief supplies the chain, the local/import call and the period for most of these.
No matching product was found in New Horizons, Return to the Orient, the Satanoy/Liyandra repo
or the Mod-Library shared-product folders for achiote, huarache, sombrero, tannery, saddle or
pottery. **CONFIRMED** — grep of `Mod-Library/**/*.xml` and
`Projects/Team/New-Venture-to-Liyandra/data/config/export/main/asset/assets.xml`.

| Candidate | Historical fit | Chain shape | Reuse | Verdict |
|---|---|---|---|---|
| Leather and huaraches | Cattle, hides (exported), tallow, leather and huaraches are all in the brief; **CONFIRMED** | Cattle Ranch → Hides → Tannery → Leather → Huarache Workshop → Huaraches | No generic vanilla leather; LoH has `Leather (2001202082)` but it is not a dependency | **Include.** 4 stages, 3 new products. |
| Sombreros | Local palm-straw or felt hats; fine felt imported; **CONFIRMED** | Sisal Fibre + Cotton Thread → Sombrero Weaver → Sombrero | `Bombin (120037)` is a different hat; no match | **Include.** Coarse henequén/cotton hat is the game compromise for palm straw. |
| Candles | Beeswax and candles local; **CONFIRMED** | Honey + Cotton → Chandler → Candles | Vanilla `Candles (117701)` and `Candle Maker (114461)`; recipe is Honey `114370` + Cotton `1010253` | **Include.** Reuses the vanilla product and recipe exactly. |
| Pottery | Local pottery is marked (inference) in the brief | Clay Pit → Ceramics Workshop → Ceramics | Vanilla `Ceramics (118724)`, `Ceramics Workshop (118725)`, `clay (1010201)` | **Optional.** The New World has no free-standing clay source; a clay deposit must be painted on the map. The New World Clay Pit `factory_colony01_04 (Clay Pit) (101267)` declares `<BaseAssetGUID>1010283</BaseAssetGUID>` (the Brick Factory, clay → bricks) and overrides neither input nor output, so it does **not** output raw clay. **CONFIRMED** — vanilla `assets.xml:551142`, `:551316`, base at `:488678`. The real clay pit is the OW slot building `factory_11 (Clay Pit) (100416)`. |
| Furniture | Furniture was an **import** in the research brief; **CONFIRMED** | — | — | **Reject.** A local furniture chain contradicts the brief. |
| Achiote / recado | Achiote and recado rojo are Yucatecan; **CONFIRMED** | Achiote Grove → Achiote Seed → Achiote Mill → Recado | No match; vanilla `Spice (114369)` is Enbesa | **Include.** 2 stages, 2 new products, new fertility. |
| Piloncillo | Cane sugar and piloncillo local in the east and south; **CONFIRMED** | Sugar Cane Farm → Trapiche → Cane Juice → Piloncillo Works → Piloncillo | Vanilla `sugar (1010239)` is refined sugar, not piloncillo; keep separate | **Include.** Reuses the existing Cane Juice chain. |
| Sisal sacks / matting | Local, but the owner cut Baled Fibre and Sacks; decision 3 | — | `Sisal Cloth (2001204053)` already exists | **Reject.** Decision 3 stands. |
| Xtabentún | Commercial xtabentún is a 20th-century liqueur; **LIKELY** | — | — | **Reject.** Balché `2001204059` already carries the Maya honey drink; local vanilla was rejected in §1. |
| Vanilla | Vanilla was imported from Papantla; **CONFIRMED** | — | — | **Reject.** The audit's Phase 3 local vanilla contradicts the research. |
| Soap | Tallow soap is plausible but mundane and needs a pig chain Iximil does not have | — | Vanilla soap chain exists | **Reject** for this tier. |
| Saddlery | Saddlery fits the cattle economy but is not in the brief; **LIKELY** | Leather → Saddles | No match | **Optional 13th.** No population need row; it would be content without a consumer unless the owner adds one. |

The seven production leaves that survive are **Leather chain, Huarache Workshop, Candles
chain, Achiote Grove, Recado Mill, Piloncillo Works and Sombrero Weaver**. Pottery, saddlery
and xtabentún are rejected or deferred.

### 10.4 Recommended twelve leaves

All twelve are tier 3 and join the Comerciante tab `2001204182`. A leaf is one entry in that
`BuildingList`: a `ProductionChain` asset is one leaf, a building is one leaf. The raw farms
that sit inside a chain are not counted twice in the tab.

| # | Leaf | Type | Clone / chain | New GUIDs | Also in | Unlock |
|---|---|---|---|---|---|---|
| 1 | Bank | Civic | `service_03 (Bank) (1010365)`; product `bank (1010356)` | `2001204610` | City | T3 |
| 2 | School | Civic | `service_02 (School) (1010360)`; product `school (1010351)` | `2001204611` | City | T3 |
| 3 | Post Office | Civic | `post office standalone Colony01 (3761)`; product `Local Mail (535)` | `2001204612` | City | T3 |
| 4 | Sanatorium | Civic | `institution_colony01_03 (Hospital) (101276)`, `CityInstitutionBuilding` | `2001204613` | Public Services | T3 |
| 5 | Market Hall | Civic | `Market (1010372)` with a larger radius | `2001204614` | City | T3 |
| 6 | Leather chain | Chain | Cattle Ranch `2001204615` → Hides `2001204069` → Tannery `2001204616` → Leather `2001204070` | `2001204231` | Needs, Materials | T3 |
| 7 | Huarache Workshop | Chain end | Leather `2001204070` → Huaraches `2001204071` | `2001204617` | Needs | T3 |
| 8 | Candles chain | Chain | Apiary `2001204135` + Cotton Farm `2001204132` → Chandler `2001204618` → `Candles (117701)` | `2001204232` | Needs | T3 |
| 9 | Achiote Grove | Raw farm | Copal Grove `2001204128` pattern; output Achiote Seed `2001204072`; fertility `2001204259` | `2001204619` | Materials | T3 |
| 10 | Recado Mill | Chain end | Achiote Seed `2001204072` → Recado `2001204073` | `2001204620` | Needs | T3 |
| 11 | Piloncillo Works | Chain end | Cane Juice `2001204068` → Piloncillo `2001204074` | `2001204621` | Needs | T3 |
| 12 | Sombrero Weaver | Chain end | Sisal Fibre `2001204050` + Cotton Thread `2001204065` → Sombrero `2001204075` | `2001204622` | Needs | T3 |

The tab order should follow the tier's own pattern: the five civic buildings first (Bank,
School, Post Office, Sanatorium, Market Hall), then the seven production leaves in need order
(Leather, Huarache, Candles, Achiote, Recado, Piloncillo, Sombrero), then the existing Balché,
Mezcal and Jalea chains. Every entry stays `<Locked />`. The existing tier 3 trigger
`2001204281` (`Iximil Tier 3 at 1000 Henequenero`) lists every current Comerciante GUID in its
`UnlockAssets`; the twelve new GUIDs must be appended there, and to the creative-mode trigger
`2001204282`, which unlocks all menu content on a separate code path. **CONFIRMED** —
`[Component] Triggers/data/config/export/main/asset/assets.xml:182-235` and `:287-308`.

### 10.5 Chains in detail

**Leather chain `2001204231`.** Four stages, three new products. Cattle Ranch
`2001204615` clones `agriculture_colony01_09 (Cattle Farm) (101269)` and outputs Hides
`2001204069`; it reuses the vanilla `Cattle Pasture (101281)` field rather than copying it.
Tannery `2001204616` clones `processing_01 (Tallow Processing) (1010312)` with Hides in and
Leather `2001204070` out. Huarache Workshop `2001204617` clones `factory_colony01_07 (Bombin
Maker) (101273)` with Leather in and Huaraches `2001204071` out. Historically the hides were
also an export; the game route keeps them local, which is the right simplification. **CONFIRMED
for the goods** — research brief, animal and craft goods table.

**Candles chain `2001204232`.** The vanilla `Candle Maker (114461)` recipe is Honey `114370` +
Cotton `1010253` → `Candles (117701)`. Iximil already has both inputs: the Apiary
`2001204135` and the Cotton Farm `2001204132`. Clone the Candle Maker as Chandler
`2001204618`, change `AssociatedRegions` to `Colony01`, disable `Electrifiable`, and set
`<IsMainFactory>0</IsMainFactory>` because the Enbesa Candle Maker is the main factory for
Candles. **CONFIRMED** — vanilla `assets.xml:3266542-3266562`. Candles is an intermediate for
the Enbesa Lanternsmith and has no direct vanilla population consumer, so the need row is new.

**Achiote and recado.** Achiote Grove `2001204619` clones the Iximil Copal Grove
`2001204128` (itself a Cotton Farm clone with `NeededFertility`), swaps the fertility to
Achiote `2001204259`, and outputs Achiote Seed `2001204072`. Recado Mill `2001204620` clones
`processing_colony01_01 (Sugar Processing) (1010317)` and turns Achiote Seed into Recado
`2001204073`. The research says the paste was ground with spices; the design keeps the spice
out so the chain is self-contained, and notes `Spice (114369)` as an optional second input if
the owner wants the exact recipe. **CONFIRMED for the history** — research brief, cash and
plantation crops.

**Piloncillo.** Piloncillo Works `2001204621` clones `Sugar Processing (1010317)` and consumes
the existing Cane Juice `2001204068`, which is already made by the Trapiche `2001204606`. This
is a one-building extension of an existing tier 3 chain, the cheapest new leaf in the set.
**CONFIRMED** — research brief, cash and plantation crops; the Cane Juice chain is already in
§4.

**Sombrero.** Sombrero Weaver `2001204622` clones the Bombin Maker `101273` and consumes Sisal
Fibre `2001204050` + Cotton Thread `2001204065`, both existing Iximil goods. The historical
hat was palm straw or wool felt; henequén fibre is the game's local coarse-fibre substitute,
and the fine felt sombrero stays imported. This is the one leaf where the material is a
compromise, and it is labelled as one. **CONFIRMED for the history** — research brief, animal
and craft goods.

### 10.6 Reuse decisions

| Good | Decision | Why |
|---|---|---|
| `Candles (117701)` | Reuse vanilla product and recipe | The Candle Maker `114461` already consumes Honey + Cotton; no new product, no new icon. |
| `Local Mail (535)` | Reuse vanilla product | The Colony01 post office `3761` produces it; consumers already include Artista. |
| `bank (1010356)`, `school (1010351)` | Reuse vanilla products | The service rows already exist for other tiers; copy the row shape. |
| `market (120020)` | Reuse vanilla product | The Market Hall is a second Market, not a new service. |
| `Ceramics (118724)`, `clay (1010201)`, `Spice (114369)` | Reuse only if the optional pottery leaf ships | Vanilla products; no new GUID. |
| `Leather (2001202082)` in Land of Harvests | **Do not reuse** | Identical concept, but LoH is not a declared dependency and owner rule 4 allows shared reuse only where the owner has said so. Iximil gets its own Leather `2001204070`. The duplicate is recorded here so a future audit does not "discover" it. |
| New Horizons, Return to the Orient, Liyandra, Mod-Library | No match, no dependency | Achiote, huarache, sombrero, tannery, saddle and pottery products were searched; none exists. |
| `Bombin (120037)` | Do not reuse | A bowler, not a sombrero; different silhouette and different tier. |

No shared-mod dependency is added. The root `modinfo.json` stays as it is.

### 10.7 Needs impact

The plan's 31 Comerciante rows become 39. The new rows are eight: Bank (service), School
(service), Local Mail (service-like good), Candles, Huaraches, Recado, Piloncillo and Sombrero
(all basic). The Market Hall and the Sanatorium add no row. The luxury count stays 6 and the
lifestyle count stays 10, so the owner's 2 / 4 / 6 ladder and every existing lifestyle unlock
number are untouched. The top tier's 39 rows sit inside vanilla's 28–48 band. **CONFIRMED** —
audit §4 and §12.6.

If the owner wants the row count frozen at 31, the four craft goods can be consumed at
Henequenero instead (candles, huaraches and sombreros are everyday goods, not status goods),
but then the Comerciante tab holds production the tier does not consume, which is the failure
this expansion exists to fix.

### 10.8 GUID allocation and collision scan

A scan of every `2001204xxx` in `Projects/Anno-Forge/` (all files, not only XML) leaves the
following blocks free. The new block `2001204610`–`2001204622` sits after the owner-approved
`2001204600`–`2001204606` block; the next `200120464x` number appears only in a design note, not
in a live asset. **CONFIRMED** — grep, 2026-12-04; no hit for any GUID in the table below.

| Asset | GUID | Type | Slice |
|---|---|---|---|
| Hides | `2001204069` | Product | products 4069–4075 |
| Leather | `2001204070` | Product | products |
| Huaraches | `2001204071` | Product | products |
| Achiote Seed | `2001204072` | Product | products |
| Recado | `2001204073` | Product | products |
| Piloncillo | `2001204074` | Product | products |
| Sombrero | `2001204075` | Product | products |
| Bank | `2001204610` | `PublicServiceBuilding` | buildings 4610–4622 |
| School | `2001204611` | `PublicServiceBuilding` | buildings |
| Post Office | `2001204612` | `PostBoxBuildingWithDepot` | buildings |
| Sanatorium | `2001204613` | `CityInstitutionBuilding` | buildings |
| Market Hall | `2001204614` | `Market` | buildings |
| Cattle Ranch | `2001204615` | `FarmBuilding` | buildings |
| Tannery | `2001204616` | `FactoryBuilding7` | buildings |
| Huarache Workshop | `2001204617` | `FactoryBuilding7` | buildings |
| Chandler | `2001204618` | `FactoryBuilding7` | buildings |
| Achiote Grove | `2001204619` | `FarmBuilding` | buildings |
| Achiote Mill | `2001204620` | `FactoryBuilding7` | buildings |
| Piloncillo Works | `2001204621` | `FactoryBuilding7` | buildings |
| Sombrero Weaver | `2001204622` | `FactoryBuilding7` | buildings |
| Leather chain | `2001204231` | `ProductionChain` | chains 4231–4232 |
| Candles chain | `2001204232` | `ProductionChain` | chains |
| 13 descriptions | `2001204384`–`2001204396` | `InfoDescription` | descriptions 4384–4399 |
| Achiote Fertility | `2001204259` | `Fertility` | fertilities 4253–4269 |

**Demand vs free space.** Products: 7 used of 31 free in 4069–4099. Buildings: 13 used of 40
free in 4610–4649. Chains: 2 used of 19 free in 4231–4249. Descriptions: 13 used of 16 free in
4384–4399. Fertility: 1 used of 17 free in 4253–4269. The allocation needs **no recycled
GUID**: every slot was never assigned, so there is no stale identity to confuse a later audit.

The optional pottery leaf would need Ceramics Workshop `2001204623`, a Clay Pit clone and a
Clay Pit chain; the optional saddlery would need Saddlery `2001204624`, Saddles `2001204076`
and a description `2001204397`. Both fit.

### 10.9 Build risk

| Class | Assets | Risk |
|---|---|---|
| Simple civic clone | Bank, School, Post Office, Sanatorium, Market Hall | Medium. Two use Old World models in a Colony01 session; Post Office brings mail logic; Market Hall duplicates the Market service. Render check required. |
| Clone with a vanilla product | Chandler (Candles), optional Ceramics Workshop | Medium. `IsMainFactory` must be 0; no gate reads it. |
| New product, one factory | Tannery, Huarache Workshop, Achiote Mill, Piloncillo Works, Sombrero Weaver | Low. Each is a copied `FactoryBuilding7` with new inputs and outputs. |
| New raw farm | Cattle Ranch, Achiote Grove | Medium. FarmBuilding + field + fertility; the achiote fertility must be painted on the map. |
| New chain assets | Leather chain, Candles chain | Low; standard `ProductionChain`. |

Hard checks that no gate will do for you, because every new product is above
`2001202082`: `<IconFilename>`, inline `<Text><LocaText>`, a GUID in the Iximil band, and
membership of `120055` (`StandardProductStorageList`). **CONFIRMED blind spot** — HARD-RULES
§6b. Also by hand: every factory disables `Electrifiable`; the Chandler and the optional
Ceramics Workshop carry `<IsMainFactory>0</IsMainFactory>`; every building, product and chain
has text in all 11 languages.

### 10.10 Open decisions for the owner

1. **School and Post Office reverse decision 3.** Approve both, or replace them with the
   optional pottery and saddlery leaves so the count stays at 12.
2. **The Comerciante need list grows from 31 to 39 rows.** The 2 / 4 / 6 luxury ladder and the
   lifestyle unlock numbers do not move. Confirm the eight new rows.
3. **The Market Hall is a second Market.** Confirm the duplicate service is acceptable, or
   swap it for pottery (needs a clay deposit) or saddlery (needs a consumer row).
4. **GUID block `2001204610`–`2001204622`.** This extends beyond the approved
   `2001204600`–`2001204606`; confirm the allocation.
5. **Achiote Fertility `2001204259`.** It must be painted on the Iximil map in the map editor,
   which is GUI-only.
6. **Models.** The Bank and School are Old World models. A render is the only way to judge
   whether they read as Mérida; the owner should look before the text is written.

### 10.11 What is not verified

| Item | Label | What settles it |
|---|---|---|
| Banco de Yucatán 1869, school expansion 1870s, O'Horán 1906 | **LIKELY** | Not in the research brief; a period source or the owner's own reading. |
| Post Office mail logic survives the clone | **UNVERIFIED** | A game launch and a mail delivery. |
| Bank and School service rows fit Comerciante | **UNVERIFIED** | Copy the vanilla Engineer/Artisan row values, then launch. |
| Market Hall's larger radius does not conflict with the Market | **UNVERIFIED** | A game launch. |
| Achiote field and fertility behave like the Copal Grove | **LIKELY** | The Copal Grove is the live precedent; not launched. |
| Old World bank/school models render in the New World | **UNVERIFIED** | A render; the owner must see it. |
| The twelve leaves read as a full tab | **GUESS** | Aesthetic judgement; only a render settles it. |
| No game launch was performed | **UNVERIFIED** | All checks are offline reads. |

**What this section does not do:** it does not edit any game XML, population, menu, SBR file or
`modinfo.json`. It allocates only inside `2001204000`–`2001204999`, adds no shared-mod
dependency, and changes no luxury or lifestyle unlock number.
