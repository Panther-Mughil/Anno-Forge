# Iximil audit resolution — 2026-12-01

Status of every finding in `AUDIT-2026-12-01.md`, with the commit that carries the
change. Nothing here is game-verified unless it says so. The audit itself is a claim set,
not authority; finding 3 is rejected on evidence.

## Ranked findings

| # | Finding | Status | Where |
|---|---|---|---|
| 1 | Tier 2 blocked by a workforce loop | Fixed | `38fa70b`, plus the three earlier Milpero reassignments |
| 2 | Complete economy needs three DLCs | Resolved by owner decision: require Seeds of Change, New World Rising and Land of Lions; documented | `DESIGN.md` §5, `778c751` |
| 3 | Fertilities missing from the host region list | Rejected — see below | — |
| 4 | Discovery reward can be relocked by SBR | Fixed, and a repeatable source added | `9559a8c`, `9c6633d`, `7bddd09` |
| 5 | Quay `InternalID` collisions | Fixed: 33/34 → 15/16 | `b683dd0` |
| 6 | Three Big Harbour leaves unlock at entry | Fixed in the XML trigger and SBR | `4e4f5d5`, `a4e85ef0` |
| 7 | Six stock needs with no `Amount` | Fixed; Atole uses its real vanilla rate | `13a20c8`, `cf6d389` |
| 8 | Six trade splines end at the old harbor | Fixed: all Iximil-side legs rebuilt to the pier | `cb7a5a5` |
| 9 | Product lists, Statistics filters and Market storage stale | Fixed: lists derived from needs and thresholds; global filters wired; Market list 41 entries | `3ebe5c5`, `b65303d` |
| 10 | Green Gold news dispatch and buff expiry | Deferred until the cycle is observed in game | — |
| 11 | Mayan Agronomist covers three of seven farms | Fixed: all seven; allocation switched to GuildHouse on vanilla precedent | `e4912f0` |
| 12 | World-map hotkey uses a label not in the dataset | Fixed: `Numpad8` | `7ecfded` |
| 13 | Placeholder-quality art and geometry | Deferred to the art pass | — |
| 14 | Unlock order drift and the estate | Resolved by owner: shipped order stands; estate deferred | `DESIGN.md` §6, `778c751` |
| 15 | Placeholder translations and test coverage | Test extended to 17 checks; translations still English placeholders | `6a78f855` |

## Finding 3 — why it is rejected

The audit proposed adding Henequén, Copal and Sapadilla fertilities to Region South
America (5000001) `AllowedFertilities`. That list drives random island generation for the
whole host region, so patching it would let vanilla New World islands spawn Iximil crops.

Marudia is the counter-example: Land of Harvests adds five custom fertilities to its own
session's map metadata and ships no `AllowedFertilities` patch anywhere, and the owner
confirmed the five-crop table renders in game (2026-11-25/26). Iximil already stores its
three fertility IDs in its map metadata the same way. The correct check is therefore a
look at a claimed Iximil island in game, not a region patch.

## Finding 4 — what the repeatable source is

The one-time payout is now reliable: the discovery pool carries `IgnoreUnlocks` (vanilla
191040's shape) and the 14 items plus three reward helpers are out of SBR's gated content,
so SBR cannot relock them before an Old World payout.

The repeatable source is La Fortune, the New World third-party trader. Its four offering
pools (MidGame 192065, LateMidGame 192066, LateGame 192067, EndGame 192071) now carry all
14 specialists with weight 10. The owner accepted the consequence: they can appear on any
New World map from MidGame when pirates are enabled.

## Still needs a game launch

Every fix above is offline-verified only. The fresh-save checklist is in the session reply
and in `BUILD-PLAN.md` phase 8.
