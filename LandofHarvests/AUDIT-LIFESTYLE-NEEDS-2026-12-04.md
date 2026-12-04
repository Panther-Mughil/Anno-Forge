# Lifestyle needs — audit for Marudia (2026-12-04)

**Status:** research, and batch one is built. The audit itself changed no game or mod file.
Batch one was built on 2026-12-04 in Anno-Forge `daaf85f`. A first game look showed blank
goods icons, so the eight goods were also added to the population keyword lists in
`18fe777`. The icon fix is UNVERIFIED until the save is reloaded.
**Question:** how does Anno 1800 set up lifestyle needs in every region, how do New Horizons
and Return to the Orient copy it, and which of those patterns fit Land of Harvests?

**Authority:** `PROJECT.md` remains the project's source of truth for status and decisions.
This file is the evidence and recommendation. The detailed per-tier evidence is in
`Scratch/lifestyle-needs-2026-12-04/forge-report.md` and
`Scratch/lifestyle-needs-2026-12-04/historical-report.md`.

Labels: **CONFIRMED** = file:line or counted output. **LIKELY** = consistent with the data,
not seen in game. **GUESS** = inference. **UNVERIFIED** = not checked.

---

## 1. Answer in one paragraph

**CONFIRMED.** A lifestyle need is not a separate system. It is an ordinary need row in a
population tier, marked with `<IsBonusNeed>1</IsBonusNeed>`. Vanilla has **112** such rows
across 14 tiers, and every one also carries
`<ExcludePopulationFromMoneyAndConsumptionCalculation>1</ExcludePopulationFromMoneyAndConsumptionCalculation>`.
The owner's hypothesis holds: of the 75 rows that consume a real good, **57 (76 %) use a
good their own region does not produce**. The share rises to 92 % in Enbesa and 100 % in the
Arctic. Land of Harvests has **zero** lifestyle rows today, so Marudia has no lifestyle
panel at all.

---

## 2. What a lifestyle need is

The need list lives at `PopulationLevel7 / PopulationInputs / Item`. Basic and lifestyle
needs share that list. The category is the flag, not a separate list. **CONFIRMED** —
`grep -c IsBonusNeed` on the vanilla `assets.xml` returns 112, and all 112 sit in that path.

| Tag | Vanilla value | Meaning |
|---|---|---|
| `IsBonusNeed` | `1` on 112/112 | The row is a bonus need. It does not count toward upgrade population, and it renders in the separate lifestyle panel. |
| `ExcludePopulationFromMoneyAndConsumptionCalculation` | `1` on 112/112 | The extra residents from the bonus row stay out of the money and consumption totals. |

Copy-ready shape, verbatim from `assets.xml:667056-667067` (sugar in Farmers):

```xml
<Item>
  <Product>1010239</Product>
  <Amount>0.0002</Amount>
  <SupplyWeight>1</SupplyWeight>
  <MoneyValue>19</MoneyValue>
  <AdditionalGlobalUnlockRequirement>
    <Population>15000002</Population>
    <MinPopulationAmount>500</MinPopulationAmount>
  </AdditionalGlobalUnlockRequirement>
  <ExcludePopulationFromMoneyAndConsumptionCalculation>1</ExcludePopulationFromMoneyAndConsumptionCalculation>
  <IsBonusNeed>1</IsBonusNeed>
</Item>
```

Field notes, all **CONFIRMED** from the data dump:

- `Amount` is what one full house consumes per second. 108 of 112 rows have it.
- The other 4 are abstract service needs (Beach `6265`, Cinema `5830`, Samba School
  `5831`), with no stock and no `Amount`.
- `HappinessValue` is never on a lifestyle row (0/112). Lifestyle rows add residents, not
  happiness points.
- `AdditionalGlobalUnlockRequirement` stages the row behind a population count. 97 of 112
  use it.
- 9 of 112 use `RequiredBuildings` instead, tying the row to a residence type.

---

## 3. What vanilla does, by region

| Region | Tiers | Lifestyle rows | Rows with a real good | Imported | Share |
|---|---|---|---|---|---|
| Old World | 5 | 45 | 30 | 19 | 63 % |
| New World | 3 | 27 | 14 | 11 | 79 % |
| Enbesa | 2 | 12 | 12 | 11 | 92 % |
| Arctic | 2 | 13 | 7 | 7 | 100 % |
| Scholars + Tourists (DLC) | 2 | 15 | 12 | 9 | 75 % |
| **Total** | **14** | **112** | **75** | **57** | **76 %** |

**CONFIRMED** by the per-tier tables in the forge report. The patterns that matter:

- **Enbesa is the purest import economy.** Shepherds take Old World grain, canned food and
  Jam, New World ponchos and Tabasco. Elders take cotton cloth, sewing machines, soap,
  herbs, orchid, and Arctic goose feathers. All six Elder rows are imports.
- **The Arctic imports all seven** of its real-good lifestyle rows: bread, tallow and
  dynamite from the Old World, rum, mezcal and motor from the New World, plus mail from its
  own postal network.
- **The New World imports Old World and Enbesa goods.** Jornaleros take basic clothes and
  Teff. Obreros take glasses, Typewriter and Scriptures. Artista take light bulbs,
  champagne, Billiard, Lanterns, jewelry and Souvenir, six of six imported.
- **The Old World is the mildest at 19 of 30.** It mixes local flour, soap, wool, clay, beef
  and fur with New World sugar, rum, chocolate, perfume and film, and Enbesa Hibiscus,
  Paper and Tobacco Pipe.
- **Mail is a separate class.** The three mail goods per tier live in the mail storage
  lists, not in the general warehouse list `120055`. Do not copy a mail row until its
  producer is settled.

---

## 4. How an imported good reaches the house

There is no special transport for a lifestyle good. The good must sit in the island
warehouse, because the row consumes it every second. Three vanilla routes put it there:

1. **Trade route to a harbour warehouse.** The normal route. Every consumable lifestyle good
   is in `StandardProductStorageList (120055)`, so any harbour store accepts it. **LIKELY**
   (mechanic, not directly visible in the asset data).
2. **Docklands import.** The Docklands DLC has a dedicated import building. **LIKELY.**
3. **A passive item or festival buff** supplies the need directly through
   `ProvidedNeed`. Real examples: Armagnac Bottles `192020` provides beer `1010214`,
   SpiritualFestivalAfricaResBuff `142919` provides Tapestries `114404`. **CONFIRMED.**

Two hard rules:

- **Storage:** every consumable lifestyle product is in `120055` (55 of 55). A reused vanilla
  good is already there. A new LoH good needs its own add, which LoH already does.
- **Text:** reusing a vanilla good needs no text work. A new good needs all 11 language
  files plus inline text and an icon. LoH already ships the 11 files.

The per-region marketplace lists (`120057`, `120058`, `120059`, `122362`) feed the Market
building, not the warehouse. They are a display list, not a consumption gate. Vanilla omits
sugar, flour, beef and Hibiscus from their regional market lists yet still consumes them.
**CONFIRMED.**

---

## 5. What the two study mods do

**New Horizons 1.0.0** proves a custom region can live on another region's goods. Its Asia
tiers import Enbesa Cinnamon `133093`, Salt `114358`, Spice `114369` and inlay `1010242`,
plus sewing machines, wool, herbs, cigars, husky, Lanterns, fur, and four mod goods. It uses
the same two flags as vanilla. **CONFIRMED.**

**Return to the Orient 0.6.2** does the same for `Mod3`. Its Nomads import Old and New World
bread, beef, chocolate, clay, dyes and nandu leather. Its Envoys import soap, medications,
orchid, Tobacco Pipe, film, Souvenir and astrolabes. Its own source states the storage rule:
"Every good Orient residents consume, lifestyle needs included." **CONFIRMED.**

The lesson for LoH is direct: a session that reuses a vanilla region menu can import goods
from every other session through ordinary trade routes. No new system is needed.

---

## 6. Land of Harvests today

**Uzhavar `2001202021`** has six rows, all basic. **Vanigar `2001202031`** has eleven rows,
all basic. Across the whole mod, `IsBonusNeed` appears **zero** times and
`AdditionalGlobalUnlockRequirement` **zero** times. **CONFIRMED** by grep.

What already exists:

- Every LoH good `2001202060`–`2001202082` is in `120055` (storage).
- `StandardMarketplaceMarudiaStorageList (2001202200)` exists and holds the LoH goods and
  Rice `1440200`.
- All 11 text files exist.
- A building-supplied service need already works: the Therukoothu outputs variety theatre
  `1010352`, which satisfies the Uzhavar service row.

What is missing:

1. No lifestyle row on either tier, so no lifestyle panel.
2. No population staging on any need row.
3. No vanilla imported good in the Marudia market list.
4. Mail has no storage path in Marudia and should stay out of the first batch.

---

## 7. Reusable vanilla goods

Every good below already has an icon and 11-language text, is in `120055`, and is already a
lifestyle need somewhere. The numbers are a copy-ready starting `Amount` / `SupplyWeight`
from a tier that uses it.

**From the New World:** sugar `1010239` (0.0002/1), rum `1010257` (0.0003333/2), Tabasco
`25506` (0.0001667/1), chocolate `1010258` (0.00025/2), soccer balls `5803` (0.0001667/3),
perfume `5388` (0.000125/4), scooter `5391` (0.0001083/7), mezcal `6600` (0.00025/3), ice
cream `5382` (0.0003333/6), medications `5397` (0.0002778/7), ventilators `5395`
(0.00025/10), film `5392` (0.0001875/5), herbs `5383` (0.0002833/2), orchid `5386`
(0.0008333/3), felt `120044` (0.000375/1), bombin `120037` (0.00325/15), ponchos `120043`
(0.0005333/2).

**From Enbesa:** Hibiscus `114364` (0.0001667/3), Teff `114367` (0.0002833/2), Paper
`117702` (0.0005/5), Tapestries `114404` (0.0002667/4), Tobacco Pipe `114414`
(0.0001111/3), Scriptures `117698` (0.000125/3), Lanterns `117699` (0.0003/4), Wanza Wood
`114356` (0.0006667/1), Spice `114369`, Salt `114358`, inlay `1010242`, Cinnamon `133093`.

**From the Arctic:** bear fur `112695` (0.0001083/6), goose feathers `112697` (0.0000833/2),
husky `112698`, motor `5390` (0.00025/5).

**From the Old World:** flour `1010235` (0.0004/1), soap `1010203` (0.0005208/2), wool
`1010197` (0.001/1), clay `1010201` (0.0013333/1), glasses `120030` (0.0001333/1), light
bulbs `1010208` (0.0003333/4), champagne `120016` (0.0003/2), jewelry `1010250`
(0.0003333/6), basic clothes `1010237` (0.00025/2), canned food `1010217` (0.0001667/3),
bread `1010213` (0.0001667/2), tallow `1010234` (0.0005/3), dynamite `1010222` (0.0001/3),
grain `1010192` (0.0001458/1), sewing machines `1010206` (0.0003/2), cotton cloth `1010240`
(0.001/3), salpeter `1010232` (0.0001833/4).

---

## 8. Historical evidence — 1800s Tamil Nadu

The full sourced report is `Scratch/lifestyle-needs-2026-12-04/historical-report.md`
(40 sources). Its strongest findings, with the evidence grade it gives:

**The import economy was real and large. CONFIRMED.** In 1889–90 the Madras Presidency's
sea-borne imports were about 9.5 crore rupees. Cotton manufactures alone were 4.15 crore,
and cotton twist and yarn another 1.47 crore. Kerosene, spices and areca nut, provisions,
drugs and sugar followed [Memorandum on the Progress of the Madras Presidency, 1893].

**The eight best-documented goods for a game need:**

| Good | Tier fit | Why it fits | Evidence |
|---|---|---|---|
| Betel leaf and areca nut | Uzhavar, cultural | The universal habit. Areca was imported in bulk from Ceylon and the Straits. The leaf is local. | CONFIRMED (habit and nut import) |
| Kerosene and lamps | Uzhavar, household | The late-century mass good. Madras imported about 20 lakh rupees in 1889–90 and 38.8 lakh in 1898–99. | CONFIRMED |
| European cotton cloth | Uzhavar, comfort | The largest import class, and cheap enough that a coastal ryot gave one-quarter the grain for cloth in 1890 that he gave in 1850. | CONFIRMED |
| Salt | Uzhavar, food | Universal necessity and a government monopoly, supplied by local pans and by Bombay. | CONFIRMED |
| Coffee | Vanigar, food and drink | The hot drink that actually spread. A Cuddapah gazetteer records a morning coffee habit by 1915. Tea stayed elite. | CONFIRMED (habit), LIKELY (Madras scale) |
| Sugar | Both, food | A cheap luxury with festival and beverage use. | CONFIRMED |
| Tobacco | Uzhavar, cultural | A universal male habit, with Jaffna cheroots and local cigar factories. | CONFIRMED |
| Dried fish | Uzhavar, food | Poor-household protein and a documented coastal trade with Ceylon. | CONFIRMED |

**The Vanigar luxury layer. CONFIRMED as imports, weaker as household habits.** Tea,
biscuits, tinned provisions, liquor, dates, mirrors, crockery and clocks were imported and
socially visible. The specific Tamil household use is LIKELY rather than CONFIRMED for tea,
crockery and clocks.

**Class logic.** Uzhavar goods were cheap, repeat-consumed and local or coastal. Vanigar
goods were imported, display-oriented and less frequent. The Imperial Gazetteer marks the
divide with "finer clothing, more jewels, and better household utensils."

**Local, not imported.** Betel leaf, turmeric, coconuts, incense and sandalwood were made in
the region. They belong in production or local needs, not in an import story.

**The durables caution.** Mirrors, clocks, crockery and furniture were bought once and
inherited. Anno needs are consumed every second. Use durables as construction or upgrade
requirements, not as per-minute lifestyle rows.

**Where the evidence is weaker.** Tea consumption before 1900, and the Madras-specific use
of mirrors, crockery and clocks, are LIKELY, not CONFIRMED. Dates, attar and aerated water
are also LIKELY. The report marks each one.

---

## 9. Recommended first lifestyle batch

The historical top eight and the game-data map agree on the shape, but not every good is
ready. Sixteen of the twenty shortlisted goods already have a vanilla product. Four do not:
umbrellas, dates, quinine and a true kerosene. Betel and areca have no vanilla product
either, but LoH already ships their art and text.

Two goods exist but are not consumable in vanilla: Salt `114358` and Camphor `134616` are
Resource-category assets with no vanilla need row. Salt has a precedent as a lifestyle row
in New Horizons, but it would be a new use. Glass `1010241` is an Intermediate, not a food or
household consumable.

**A first batch that needs no new art, no new text and no DLC:**

| Tier | Good | Product GUID | Amount / SW | Vanilla row copied from | Why |
|---|---|---|---|---|---|
| Uzhavar | cotton cloth | `1010240` | 0.001 / 3 | Elders lifestyle | The largest historical import, and it reached the poorest households |
| Uzhavar | sugar | `1010239` | 0.0002 / 1 | Farmers lifestyle | A cheap luxury with festival use |
| Uzhavar | cigars | `1010259` | 0.00037037 / 2 | Investors basic | The tobacco habit, as the closest vanilla product |
| Uzhavar | fish | `1010200` | 0.0004166667 / 3 | Farmers basic | Dried fish, the poor-household protein |
| Vanigar | coffee | `120032` | 0.000784314 / 2 | Engineers basic | The hot drink that actually spread in the south |
| Vanigar | canned food | `1010217` | 0.0001666667 / 3 | Shepherds lifestyle | Tinned provisions, the colonial import |
| Vanigar | beer | `1010214` | 0.000512821 | Artisans basic | The documented liquor import |
| Vanigar | rum | `1010257` | 0.0003333333 / 2 | Workers lifestyle | A second, stronger liquor for the merchant tier |

All eight are base-game products, already in `StandardProductStorageList (120055)`, and none
is produced by a LoH chain, so every one is an import for Marudia. Add each to
`StandardMarketplaceMarudiaStorageList (2001202200)` so the Marudia market shows it.

**UI lists (added 2026-12-04 after the first game look).** The population panel resolves a
good's icon through its population's keyword-filter lists, not through the need row alone.
The eight goods also had to go into `UzhavarConsumerGoods (2001202028)`,
`UzhavarUnlockGoods (2001202029)`, `VanigarConsumerGoods (2001202038)` and
`VanigarUnlockGoods (2001202039)`. Vanilla's Obrero lists carry their lifestyle goods the
same way. Without this, the need rows render but the goods' icons are blank.

**Suggested staging.** Give each row an `AdditionalGlobalUnlockRequirement` on its own tier
level, mirroring the existing schedule. A starting proposal is Uzhavar at 50, 100, 200 and
300, and Vanigar at 1, 300, 600 and 1000. The exact counts are a balance decision.

**Phase 2, once the owner accepts DLC goods or new art:**

- **Salt `114358`** (Land of Lions) — strong history, and New Horizons already consumes it as
  a lifestyle row.
- **Tea `114390`** (Land of Lions) — weaker history than coffee, but a strong Vanigar marker.
- **Biscuits `135229`** (High Life) — the tea-shop luxury.
- **Oil lamps `112702`** (The Passage) — the closest thing to kerosene. A dedicated
  Kerosene product would be more honest and needs new art and text.
- **Ceramics `118724`** (Land of Lions) — the crockery stand-in.
- **New products with new art:** kerosene, dates and dried fruit, quinine, umbrellas, and a
  true porcelain. Quinine is the best medicine candidate because the government distribution
  is documented with numbers.
- **Durables** — mirrors, clocks, pocket watch `1010246`, jewelry `1010250` — belong as
  construction or upgrade requirements for Vanigar houses, not as per-minute needs.

**The betel question.** Betel and areca ranks first on historical fit. LoH already produces
Areca Nut `2001202077`, Betel Leaf `2001202076` and Vetrilai Pakku `2001202069`, and
Vetrilai Pakku is already a Vanigar basic need. It is local production, not an import. Keep
it as a basic need, or add a second, higher-grade betel lifestyle row at Uzhavar if the owner
wants the habit represented twice. It does not belong in an imported-lifestyle story.

**What this batch costs.** Eight need rows on two population assets, eight market-list
entries, sixteen UI-list entries (consumer and unlock on each tier), and no new art or text.
The first game check must confirm the lifestyle panel renders in Marudia with every icon and
that the resident formula does not shift an existing save.

---

## 10. Traps

1. **Use both flags.** `IsBonusNeed` alone leaves the bonus residents in the money and
   consumption maths. Vanilla always pairs it with the `Exclude…` flag. **CONFIRMED.**
2. **Give every row a real unlock.** 97 of 112 rows use `AdditionalGlobalUnlockRequirement`.
   Without one, the row is live at population zero.
3. **No `HappinessValue` on a lifestyle row.** Vanilla never uses it there.
4. **The good must be in `120055`.** Reused vanilla goods already are.
5. **Add a reused good to the Marudia market list** if the Marudia market should show it.
   Return to the Orient does exactly this and says why.
6. **Do not copy a mail row yet.** The producers of Region Mail `536` and InterSession Mail
   `2524` are unverified.
7. **A service need needs a building.** LoH already does this for variety theatre via
   Therukoothu.
8. **Adding a row changes the resident formula.** New Horizons documented a population shift
   when a satisfaction need became a lifestyle need. Test on a throwaway save.

---

## 11. What is not verified

- The lifestyle panel rendering in Marudia. **UNVERIFIED** — needs a game launch.
- The producers of Region Mail `536` and InterSession Mail `2524`. **UNVERIFIED.**
- Docklands as an arrival route. **LIKELY.**
- Whether the four abstract service rows are supplied by a building or a module.
  **UNVERIFIED.**
- The historical evidence is a desk study of published sources. No archive visit was made.
  The gaps are listed in `historical-report.md` §10.3.

## 12. Where the evidence lives

- **Game data:** `Scratch/lifestyle-needs-2026-12-04/forge-report.md` — the per-tier audit,
  the schema, the storage and arrival rules, the two study mods, the full reusable-goods
  list, and §13, the historical shortlist mapped to vanilla products.
- **History:** `Scratch/lifestyle-needs-2026-12-04/historical-report.md` — 40 cited sources,
  the import tables for 1889–90 and 1898–99, the goods catalogue, the ranked shortlist and
  the source limitations.
- **This file:** the decision-ready summary. `PROJECT.md` §7.1 LoH-1 points here.
