# The Golden Fibre / Iximil — content plan (2026-12-03)

**Status:** design only. No game XML, no SBR file, no population file and no menu was edited.
**Evidence base:** `CONTENT-AUDIT-2026-12-03.md` (read-only audit of the live game corpus).
**Adds one new rule on top of the audit:**

> Lifestyle-style goods may be imported and need no local production. The owner names
> rum, coffee, cigars, beer and chocolate. Everything else — basic, luxury and service
> needs, and any good the region consumes as one of those — must be made locally with a
> real chain.

This rule changes the audit's Phase 1. The audit proposed four new raw farms (cocoa,
coffee, sugar, tobacco) to give Chocolate, Coffee, Rum and Cigars depth. Under the new
rule those four goods are imported, so the farms are **cancelled**. The plan below needs
7 new buildings, not the audit's 17.

All counts are taken from the three population files:

| File | Rows | Basic¹ | Luxury | Service | Lifestyle |
|---|---|---|---|---|---|
| `milpero.include.xml` | 18 | 6 | 2 | 1 | 9 |
| `henequenero.include.xml` | 25 | 10 | 4 | 2 | 9 |
| `comerciante.include.xml` | 31 | 13 | 6 | 3 | 9 |

¹ includes the market building row. **CONFIRMED** — top-level `<Item>` count in each
`PopulationLevel7/PopulationInputs`.

---

## 1. Need classification

"Importable" and "must be local" are **production** decisions. They do not change a
row's need class, so the owner's luxury ladder (2 / 4 / 6) is untouched.

### 1.1 Importable — no local chain required

| Good (GUID) | Where it appears | Why importable |
|---|---|---|
| Chocolate (1010258) | Luxury, T1/T2/T3 | Owner-named. **Moved** from the audit's "must be local" set. |
| Cigars (1010259) | Luxury, T3 | Owner-named. **Moved** from the audit's "must be local" set. |
| Coffee (120032) | Lifestyle, T1/T2/T3 | Owner-named. |
| Rum (1010257) | Lifestyle, T1/T2/T3 | Owner-named. |
| Beer (1010214) | Lifestyle, T1/T2/T3 | Owner-named. |
| Champagne (120016) | Lifestyle, T1/T2/T3 | Lifestyle-only good. |
| Jewelry (1010250) | Lifestyle, T1/T2/T3 | Lifestyle-only good. |
| Glasses (120030) | Lifestyle, T1/T2/T3 | Lifestyle-only good. |
| Scriptures (117698) | Lifestyle, T1/T2/T3 | Lifestyle-only good. |
| Cinnamon (133093) | Lifestyle, T3 | Lifestyle-only good. |
| Lime (2001204056) | Lifestyle, T1/T2/T3 | Lifestyle-only, so importable by rule. A local chain already exists and is kept (see §2). |

**The two moved goods.** Chocolate (1010258) and Cigars (1010259) are currently
**luxury** rows at every tier they appear. The owner's rule names them importable, so
they move to this set. Their rows stay luxury rows; only the requirement to build a
chain is lifted. **CONFIRMED** for the current class — `milpero.include.xml:103-111`
(Chocolate, `HappinessValue`), `comerciante.include.xml:187-193` (Cigars,
`HappinessValue`).

**Existing local factories for importable goods** — Chocolate Workshop (2001204136),
Coffee Roastery (2001204138), Rum Distillery (2001204139), Brewery (2001204164) and
Cigar Factory (2001204163) — are now **optional local flavour**. They import their own
input and produce a vanilla good. The plan does not delete them.

### 1.2 Must be local — basic goods

| Good (GUID) | Tiers | Current local status |
|---|---|---|
| Tortillas (2001204054) | T1/T2/T3 | **Chain, depth 2** — Tortillería (2001204124) ← Maize Farm (2001204131). |
| Manta (2001204055) | T1/T2/T3 | **Chain, depth 2** — Manta Loom (2001204125) ← Cotton Farm (2001204132). |
| Hammock (2001204052) | T1/T2/T3 | **Chain, depth 3, 2-input** — Hammock Workshop (2001204122) ← Sisal Rope (2001204141) ← Henequén Plantation (2001204120), plus Cotton Farm (2001204132). |
| Beans (2001204061) | T1/T2/T3 | **Farm only** — Bean Farm (2001204133). A raw, the vanilla fish shape. |
| Squash (2001204062) | T1/T2/T3 | **Farm only** — Squash Farm (2001204134). A raw. |
| Sisal Cloth (2001204053) | T2/T3 | **Chain, depth 2** — Sisal Loom (2001204123) ← Henequén Plantation (2001204120). |
| Burrito (120035) | T2/T3 | **Nothing** — imported finished good today. |
| Atole (25131) | T2/T3 | **Chain, depth 2** — Atole Kitchen (2001204137) ← Maize Farm (2001204131), but only one input. |
| Ponchos (120043) | T2/T3 | **Nothing** — imported finished good today. |
| Mezcal (6600) | T3 | **Nothing** — imported finished good today. |
| Jalea (5381) | T3 | **Nothing** — imported finished good today. |
| Perfume (5388) | Basic T3; also lifestyle T1/T2 | **Nothing** — imported finished good today. It is lifestyle at T1/T2 but **basic at T3**, so the rule forces it local. |

### 1.3 Must be local — luxury goods

| Good (GUID) | Tiers | Current local status |
|---|---|---|
| Copal Incense (2001204057) | T1/T2/T3 | **Grove only, depth 1** — Copal Grove (2001204128). Needs a refining workshop. |
| Chicle Gum (2001204058) | T2/T3 | **Grove only, depth 1** — Sapadilla Grove (2001204129). Needs a refining works. |
| Honey (114370) | T2/T3 | **Apiary (2001204135), depth-1 raw.** Local, but no upstream is possible for a raw. |
| Balché (2001204059) | T3 | **Depth 1** — Balché Brewery (2001204130) consumes Honey (114370) but the ProductionChain does not draw the Apiary as `Tier1`. A re-wire, not a new building. |

### 1.4 Service buildings and the market row

| Need (GUID) | Tiers | Class | Status |
|---|---|---|---|
| market (120020) | T1/T2/T3 | Building need | Supplied by the residence (`RequiredBuilding` = Milpero Hut 2001204020 / Henequenero House 2001204021 / Comerciante Manor 2001204022). Not a good. |
| chapel (120050) | T1/T2/T3 | Service | Iximil Chapel (2001204104) exists. |
| Boxing Arena (1010348) | T2/T3 | Service | Iximil Ballcourt (2001204112) exists. |
| Teatro / variety theatre (1010352) | T3 | Service | Iximil Teatro (2001204116) exists. |

**CONFIRMED** for every row above — the three population include files, need rows as
cited in §1.1 and the production files named. **LIKELY** for the Balché re-wire being
enough (the building already consumes honey).

---

## 2. New local chains

Nine chains change. Five are new; four are existing chains re-wired. All inputs are
goods Iximil already produces. No new crop, farm or fertility is required.

### 2.1 New chains

| Chain | Exact shape | Depth / fan-in | Vanilla producer cited (vanilla inputs) |
|---|---|---|---|
| **Burrito** | Burrito Maker (new) ← Maize Farm (2001204131) + Bean Farm (2001204133) | 2 / 2 | `food_colony01_05 (Burrito Maker) (101271)` ← beef (1010193) + corn (120034). **CONFIRMED** — `assets.xml:552544-552562`. |
| **Ponchos** | Poncho Maker (new) ← Cotton Farm (2001204132) | 2 / 1 | `processing_colony01_02 (Poncho Maker) (101266)` ← alpaca wool (120036). **CONFIRMED** — `assets.xml:553175-553188`. |
| **Mezcal** | Mezcal Distillery (new) ← Lime Kiln (2001204127) + Apiary (2001204135) + Maize Farm (2001204131); Lime Kiln ← Limestone Quarry (2001204126) | 3 / 3 | `DLC12 food_colony01_08 (NotTequilla) (6594)` ← Citrus Fruits (133097) + sugar (1010239) + herbs (5383). **CONFIRMED** — `assets.xml:4806643-4806762`. |
| **Jalea** | Jalea Kitchen (new) ← Squash Farm (2001204134) + Apiary (2001204135) + Lime Kiln (2001204127); Lime Kiln ← Limestone Quarry (2001204126) | 3 / 3 | `DLC12 food_colony01_06 (Jalea Maker) (5458)` ← squid (5380) + herbs (5383) + corn (120034). **CONFIRMED** — `assets.xml:4806298-4806417`. |
| **Perfume** | Perfume Works (new) ← Copal Grove (2001204128, now Copal Resin) + Apiary (2001204135) + Lime Kiln (2001204127); Lime Kiln ← Limestone Quarry (2001204126) | 3 / 3 | `DLC12 workshop_colony01_03 (Perfume Mixer) (5657)` ← orchid (5386) + Ethanol (135130) + Coconut Butter (133095). **CONFIRMED** — `assets.xml:4807968-4808082`. |

The three-input shape is deliberate: the audit found multi-input is 65 % of vanilla
chains and 80–85 % of the big mods, against 5 % in Iximil today (§5.1, G3).

### 2.2 Re-wired chains (no new building for the chain asset)

| Chain | Exact shape | Change | Vanilla precedent cited |
|---|---|---|---|
| **Copal Incense** (existing 2001204148) | Copal Grove (2001204128) → Copal Workshop (new) → Copal Incense (2001204057) | Copal Grove output changes from Copal Incense to **Copal Resin** (new); the new workshop consumes it and outputs Copal Incense. Existing chain's `Building` becomes the workshop; `Tier1` becomes the grove. | Workshop-below-grove shape, `cigars chain (500018)` (Inlay Processing + Tobacco Farm → Cigars Workshop). **CONFIRMED** for the inputs — `assets.xml:553508-553523`. |
| **Chicle Gum** (existing 2001204149) | Sapadilla Grove (2001204129) → Chicle Works (new) → Chicle Gum (2001204058) | Sapadilla Grove output becomes **Chicle Latex** (new); the new works consumes it and outputs Chicle Gum. | `chewing gum chain (137604)` / `Multifactory_SA_Chemical_Gum (135185)` ← caoutchouc (1010255) + sugar (1010239) + cinnamon (133093). **CONFIRMED** — `assets.xml:4212979-4212999`. |
| **Balché** (existing 2001204150) | Balché Brewery (2001204130) ← Apiary (2001204135) | Add `Tier1` = Apiary. The building already consumes Honey (114370). | `rum chain (500906)` shape (raw farm feeds the brewery). |
| **Atole** (existing 2001204155) | Atole Kitchen (2001204137) ← Maize Farm (2001204131) + Apiary (2001204135) | Add Honey (114370) as a second input and the Apiary as a second `Tier1`. | `Scenario02 Atole Chain (25375)` ← Corn Farm (101270) + Sugar Cane Farm (1010329). **CONFIRMED** — `assets.xml:4323922-4323933`. |

**Design call — Atole's second input.** Vanilla Atole is corn + sugar cane. Iximil has
no sugar farm and sugar cane is not on the owner's local-resource list, so the local
sweetener is Honey (114370). This keeps the good local and makes the chain 2-input.

**Design call — Perfume's aroma source.** Vanilla Perfume is orchid + Ethanol + Coconut
Butter, none of which Iximil produces. The local three-input is Copal Resin + Lime +
Honey: copal is the region's aromatic resin, and the same Copal Resin also feeds Copal
Incense. That gives one shared intermediate two consumers, the pattern the audit calls
normal (§7.2, sugar feeding chocolate/mezcal/gum).

### 2.3 New products

| Product (GUID) | Category | Producer | Consumed by |
|---|---|---|---|
| Copal Resin (new) | Resource 11702 (audit labels it Intermediate 11703; a farm output, so Resource is the safer choice) | Copal Grove (2001204128) | Copal Workshop, Perfume Works |
| Chicle Latex (new) | Resource 11702 / Intermediate 11703 | Sapadilla Grove (2001204129) | Chicle Works |

No other new product. Burrito (120035), Ponchos (120043), Mezcal (6600), Jalea (5381)
and Perfume (5388) are **existing vanilla products**; only their local producer is new.

---

## 3. Construction tabs

The audit's rule holds: a tier tab holds the chains that tier consumes; the sorted
Needs tab holds the processed-good chains; Materials holds the raws.

| Asset | Tier tab | Sorted tab(s) |
|---|---|---|
| Burrito chain + Burrito Maker | Henequenero (2001204181) | Needs (2001204186) |
| Ponchos chain + Poncho Maker | Henequenero (2001204181) | Needs (2001204186) |
| Mezcal chain + Mezcal Distillery | Comerciante (2001204182) | Needs (2001204186) |
| Jalea chain + Jalea Kitchen | Comerciante (2001204182) | Needs (2001204186) |
| Perfume chain + Perfume Works | Comerciante (2001204182) | Needs (2001204186) |
| Copal Workshop | Milpero (2001204180) via existing Copal chain | Materials (2001204183) via existing chain; add to Needs (2001204186) |
| Chicle Works | Henequenero (2001204181) via existing Chicle chain | Materials (2001204183) via existing chain; add to Needs (2001204186) |
| Balché re-wire | Comerciante (2001204182), already present | Needs (2001204186), already present |
| Atole re-wire | Henequenero (2001204181), already present | Needs (2001204186), already present |

No new `ConstructionCategory` is needed. **CONFIRMED** for the current tab memberships —
`construction_menus/assets.include.xml:30-76` (Milpero), `:105-148` (Henequenero),
`:172-185` (Comerciante), `:212-246` (Materials), `:363-404` (Needs).

The Comerciante tab moves from 3 leaves to 6 (Teatro, Balché, Cigars, Mezcal, Jalea,
Perfume). Cigars stays as an optional local factory only; if it is retired it is not
replaced, because Cigars is importable.

---

## 4. Luxury ladder and unlock order — unchanged

No need row is added, removed or re-classed. The ladder stays:

| Tier | Luxury rows | Goods |
|---|---|---|
| Milpero | 2 | Copal Incense, Chocolate (imported) |
| Henequenero | 4 | Copal Incense, Chicle Gum, Chocolate (imported), Honey |
| Comerciante | 6 | Copal Incense, Chicle Gum, Chocolate (imported), Honey, Balché, Cigars (imported) |

The lifestyle unlock order also ships unchanged: Lime 600/1/1750, Coffee 1/1/1, Rum
1000/1/1000, Beer 1/10000/1, Champagne 1/1/1, Perfume 1/6000/—, Jewelry 1/1800/1750,
Glasses 1800/2700/1, Scriptures 4000/1/9500, Cinnamon —/—/2000. **CONFIRMED** —
`MinPopulationAmount` in the three population files.

**The one phrasing to accept:** Chocolate and Cigars remain *luxury rows* but are
*satisfied by import*. That is the owner's rule applied literally, and it is why the
ladder does not move.

---

## 5. GUID demand and the new slice

### 5.1 Count

| Item | Count |
|---|---|
| New `FactoryBuilding7` buildings | 7 |
| New `Product` assets (Copal Resin, Chicle Latex) | 2 |
| New `ProductionChain` assets (Burrito, Ponchos, Mezcal, Jalea, Perfume) | 5 |
| New `InfoDescription` text GUIDs (one per building) | 7 |
| **Total** | **21** |

No new fertility: every input is an existing Iximil or vanilla crop. No new module, no
new residence, no new `ConstructionCategory`, no new `Trigger`.

### 5.2 Free space in the Buildables slice

The declared Buildables slice is `2001204100`–`2001204179` (DESIGN.md §3). Its free
slots are:

- `2001204117`–`2001204119` (3)
- `2001204168`–`2001204178` (11)

14 free. The plan needs 12 Buildables assets (7 buildings + 5 chains), so it fits
numerically. But the 3 free slots in `4117–4119` sit in the public-building numbering,
and there is no contiguous 7-slot building block left in `4100–4179` (`4120–4139` and
`4100–4116` are full). A fresh building block is cleaner and avoids mixing building
numbers into the public-building range.

### 5.3 Proposed slice

| Use | Range | Free? |
|---|---|---|
| New products | `2001204063`–`2001204064` | Yes — product slice continues; `4063–4099` unused |
| New chains | `2001204168`–`2001204172` | Yes — `4168–4178` unused |
| New buildings | `2001204600`–`2001204606` | Yes — Spare block `4539–4899` is unused |
| Building descriptions | `2001204373`–`2001204379` | Yes — description slice continues; `4373–4399` unused |

The `4600` block is a **new Buildables extension** into the spare block. It needs the
owner's approval and a one-line update to DESIGN.md §3, which currently ends Buildables
at `4179` and lists `4560–4899` as Spare.

### 5.4 The scan

Grep of every `2001204xxx` across `TheGoldenFibre/**/*.xml` returns these used blocks:

`4000–4005`, `4010–4013`, `4020–4027`, `4050–4062`, `4100–4116`, `4120–4167`,
`4179–4189`, `4219–4230`, `4250–4252`, `4270–4273`, `4279–4286`, `4321–4372`,
`4400–4425` (holes `4402–4409`, `4419`), `4480–4493`, `4500–4513`, `4520–4523`,
`4530–4538`, `4900`, `4929`, `4999`.

None of `4063`, `4064`, `4168–4172`, `4373–4379` or `4600–4606` appears. The proposal
therefore collides with no existing definition. The scan is over the mod tree only; the
band `2001204000–2001204999` is Iximil's declared band.

---

## 6. What this cancels from the audit

| Audit item | Status now |
|---|---|
| Phase 1: Cocoa Farm + Cocoa fertility | **Cancelled** — Chocolate is importable. |
| Phase 1: Coffee Farm + Coffee fertility | **Cancelled** — Coffee is importable (and the Roastery already exists). |
| Phase 1: Sugar Cane Farm + Sugar Cane fertility | **Cancelled** — Rum is importable; no sugar chain is needed. |
| Phase 1: Tobacco Farm + Tobacco fertility | **Cancelled** — Cigars are importable. |
| 4 new fertilities | **Cancelled** — 0 needed. |
| Audit's 17 new buildings | **Reduced to 7.** |
| Copal / Chicle refining | **Kept** — both are luxury and must be local. |
| Balché and Atole re-wire | **Kept** — both are local needs. |
| Burrito / Ponchos / Mezcal / Jalea / Perfume local chains | **Kept and specified** — all six vanilla-DLC goods in the brief are now local. |
| Chocolate, Coffee, Rum, Cigars, Beer local factories | **Optional** — may stay as import-fed local flavour; no upstream required. |

---

## 7. Open decisions for the owner

1. **Approve the `2001204600–2001204606` building slice** and the DESIGN.md §3 change.
2. **Copal Resin / Chicle Latex category:** Resource 11702 (farm output) or Intermediate
   11703 (audit's label). Category affects which sorted tab shows the good.
3. **Atole's second input:** Honey (proposed) or keep the single-input kitchen. Honey
   makes the chain 2-input and matches the vanilla shape.
4. **Perfume recipe:** Copal Resin + Lime + Honey (proposed) or a dedicated flower farm.
5. **Optional import-fed factories:** keep Chocolate Workshop, Coffee Roastery, Rum
   Distillery, Brewery and Cigar Factory as local flavour, or retire them.
6. **Comerciante Cigars leaf:** keep the Cigars chain in the tab (local option) or remove
   it because Cigars is importable.

---

## 8. Evidence summary and limits

**CONFIRMED:** every need row and class (§1); every current chain depth and building
input (§2); the six vanilla producer recipes, read from `assets.xml` at the lines cited;
the tab memberships; the GUID scan (§5.4).

**LIKELY:** the re-wired chains render correctly (the audit could not launch the game);
that a Resource 11702 Copal Resin is the better category than Intermediate 11703.

**GUESS:** that filling Comerciante from 3 to 6 leaves materially improves the tab's
feel; that is an aesthetic judgement and only a render can settle it.

**UNVERIFIED / needs a game launch:** whether the depth-1 wrappers (Beans, Squash, Honey)
are better left as chains or unwound into the Materials tab; whether the importable
Chocolate/Cigars rows still demand a warehouse slot in practice.
