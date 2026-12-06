
---

## To do — after every audit is in

Ordered by what the owner asked for. Tick each only when it is verified.

### SBR

- [ ] **SBR-1. Extend menu coverage to every mod that touches the New World menu.**
      Run `Source/scan.py` over the game's mod roots plus the library into a staging
      folder, merge the 20 uncovered mods into `Source/configs/mods/`, re-run the
      generator and emitter, and confirm the Marudia hide set grows by the 61 uncovered
      entries. Re-run the 156 tests and compare a fresh emit with `Mod/`.
      Done when: every one of the 20 mods' New World buildings appears in the emitted
      hide set, and the tests pass.
- [ ] **SBR-2. Stop the keep-unlocked list from misleading the audit.** Add one sentence
      to the SBR README recording that `101308`/`101309` belong to Streets Unified's own
      tab and are never relocked.
- [ ] **SBR-3. Add a coverage check to the build.** Today the emitted script asserts only
      the hide-set count, so an item missing from the source data still passes. Add a test
      that every GUID in `configs/mods/*.json` for a session's region is either in the
      hide set or owned by that session.
- [ ] **SBR-4. Decide ornament tabs.** The Colony01 ornament categories stay visible in
      Marudia. Either document that as intended or hide them. A decision, not a bug.

### Land of Harvests

- [ ] **LoH-2a. Hover region label** — awaiting the issue-2 audit, including the `Meta`
      region suggestion.
- [ ] **LoH-2b. Needs unlocked before their chain** — awaiting the issue-2 audit.
- [ ] **LoH-3. Workforce tier on tier-2 farms** — awaiting the issue-3 audit.
- [ ] **LoH-4/6. Product-list membership** for Betel Leaf, Jasmine, and the dock's
      all-goods list — awaiting the issue-4 audit.
- [ ] **LoH-5. Text GUID coverage** — awaiting the issue-5 audit.
- [ ] **LoH-8. Linen Fibres** — awaiting the issue-8 audit and the owner's choice between
      reusing the Enbesa good, changing the icon only, or a new fibre.

### Both

- [ ] **PATH-1. Windows path length.** Rename the release zip's wrapper folders so the
      worst path drops from 192 to 167. Nothing references those names. Rebuild and
      re-upload both zips.

### Release

- [ ] **REL-1. Keep both pages private** until LoH and SBR are finished. LoH needs a
      homepage link if one is wanted.
- [ ] **REL-2. In-game install check** for the SBR zip: subscribe, confirm it lands in its
      own folder, confirm Marudia still works.
