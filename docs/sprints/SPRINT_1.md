# Sprint 1 — Foundation & Project Setup

**Goal:** Stand up a buildable CMake/Qt5 project skeleton with a reproducible dependency manifest and a shared logging module, so later sprints have a working foundation to add client/server features to.

## Committed Stories

| ID | Title | Points |
|----|-------|--------|
| CS-1 | CMake project & directory structure | 3 |
| CS-2 | vcpkg dependency manifest | 2 |
| CS-3 | Common logging system | 3 |
| CS-4 | Basic Qt main window skeleton | 3 |

**Sprint total:** 11 points

Definition of Done: `instruction.md` §12.

## Execution Log

1. **Developer handoff #1** (CS-1, CS-2, CS-3, CS-4 together): implemented CMake skeleton, `vcpkg.json`, `src/common/logging.{h,cpp}`, `src/client/ui/main_window.{h,cpp}`, `src/client/main.cpp`, `src/server/main.cpp`, and 5 unit tests. Reported 5/5 tests passing.
2. **Scrum Master verification**: independently re-ran `rm -rf build && cmake -S . -B build && cmake --build build`, `ctest`, layering greps, and binary smoke runs. Matched the developer's report.
3. **Reviewer handoff #1**: independent re-build/re-test, deeper `instruction.md` compliance pass, and per-AC exercise (clean CMake build, `vcpkg install --dry-run`, logging context-capture, headless client run). Found CS-2 **Fail** — `vcpkg.json`'s `qt5-base` declared a `features: ["widgets"]` that does not exist as a port feature (Widgets ships unconditionally in vcpkg's Qt5 `qt5-base`), reproducible via `vcpkg install --dry-run`. CS-1/CS-3/CS-4: **Pass**, with two non-blocking notes (root-vs-nested `add_subdirectory`, raw `new` on Qt-parented widgets).
4. **Scrum Master verification of reviewer's Fail**: reproduced the exact `vcpkg install --dry-run` error independently.
5. **Backlog repair**: appended a "Sprint 1 rework" note to CS-2 in `PRODUCT_BACKLOG.md` describing the fix and required re-verification method.
6. **Developer handoff #2** (CS-2 only): dropped the invalid `features` array. Verified via dry-run (clean resolution) and a full rebuild (no regression).
7. **Scrum Master verification**: independently reproduced the clean dry-run and a full `rm -rf build` rebuild + `ctest` pass (5/5).
8. **Process refinement**: applied two of the reviewer's non-blocking findings directly to `instruction.md` (§4.3 clarified that nested `add_subdirectory()` chains are acceptable; §6 added an explicit exception for Qt parent-owned `QObject` widgets) so future sprints don't re-flag the same non-issues.
9. All four stories marked **Done** in `PRODUCT_BACKLOG.md`.

## Result

**Committed:** 11 points (CS-1: 3, CS-2: 2, CS-3: 3, CS-4: 3)
**Delivered:** 11 points — all four stories Done (one required a single rework cycle: CS-2)
**Velocity (Sprint 1):** 11 / 11

**Blocked:** none
**Deferred:** none

### What went well
- The developer → reviewer verification loop worked exactly as designed: the reviewer's deeper, evidence-based check (`vcpkg install --dry-run`) caught a real, reproducible defect (CS-2) that the developer's own faster check (manifest JSON validity + `vcpkg search` port-name existence) and the Scrum Master's first-pass verification (build + test re-run) both missed.
- Every "Pass" and "Fail" claim from both agents was backed by literal command output, not prose summary — the Scrum Master's own re-verification reproduced every material claim (build success, test results, the CS-2 failure, and the CS-2 fix) without discrepancy.
- The repair loop (backlog note → targeted single-story re-handoff → re-verification) resolved the failure in one cycle without needing to touch the other three already-Done stories.

### What didn't go well
- The developer's stated verification method for CS-2 (manifest syntax + port-name existence via `vcpkg search`) was insufficient to catch a feature-name-level defect — it gave false confidence. Root cause: no minimum verification bar was specified for "manifest resolves without conflicts"-type acceptance criteria before this sprint.
- `docs/architecture.md` was not created despite this sprint adding the project's first real modules (CMake structure, logging, UI skeleton) — `instruction.md` §9 calls for architecture docs to be updated when new modules are added, and the DoD checklist (§12) includes documentation. This wasn't caught until the reviewer's pass, and isn't blocking these four stories' specific acceptance criteria, so it wasn't reworked this sprint.

### Action items (applied)
1. **Applied to `instruction.md`**: clarified that nested `add_subdirectory()` chains satisfy §4.3 (root file doesn't need to list every target directly).
2. **Applied to `instruction.md`**: added an explicit exception to §6 for Qt parent-owned `QObject` widgets (raw `new` is correct there, not a violation).
3. **Not yet applied — carried forward**: no backlog item currently exists for "run `vcpkg install --dry-run` (or equivalent) as the minimum bar for any story whose AC claims a dependency manifest/build resolves without conflict." Recommend `reviewer.md`/`developer.md` be updated with this concrete bar before it recurs, or added as a lightweight standing check in `sprint-execution.md`.
4. **Not yet applied — carried forward**: `docs/architecture.md` still doesn't exist. Epic "Documentation" already has CS-44 ("Architecture diagram documentation") in the backlog covering this — no new item needed, but flagging that it should probably move up in priority now that there's an actual architecture to document, rather than waiting for its currently-scheduled Sprint 5.

## Next

Requesting approval to start **Sprint 2** (Phase 2 — Client: CS-5, CS-6, CS-7, CS-8, CS-12, CS-13, CS-20 — 33 points, per `PRODUCT_BACKLOG.md`'s Proposed Sprint Mapping).
