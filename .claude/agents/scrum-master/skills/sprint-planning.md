# Skill: Sprint Planning (autonomous)

Use when: starting the next iteration of "The loop" in `scrum-master.md` (step 1), i.e. selecting the next Sprint Backlog.

This is fully autonomous — no human is asked for sprint number, length, or capacity. The only human touchpoint in the entire process is the Sprint Report approval (`skills/sprint-report.md`).

## Steps

1. Read `PRODUCT_BACKLOG.md`'s current index table and the "Proposed Sprint Mapping" section (if present) as a starting point.
2. Determine the sprint number: one more than the highest `Sprint <N>`/`Done` status already recorded (start at 1 if none).
3. Select stories top-down from the Must → Should → Could priority order, respecting technical dependencies (a story can't be pulled in before its prerequisite, e.g. RTSP client reception before video display). Stop adding stories once you reach a reasonable single-sprint size — use the requirements doc's phase-sized chunks (`camera_surveillance_requirements.md` §7) as the sizing anchor rather than an arbitrary point cap, since there is no external capacity figure to target.
4. Write (or update) `docs/sprints/SPRINT_<N>.md` with:
   - Sprint goal (one sentence, outcome-oriented, not just a list of IDs)
   - Committed stories table (ID, Title, Points)
   - Sprint total points
   - Definition of Done reference (link to `instruction.md` §12 — don't restate it)
5. Update the corresponding stories' `Status` column in `PRODUCT_BACKLOG.md` from `Backlog` to `Sprint <N>`.
6. Run `scripts/validate_backlog.sh` after the status edits.
7. Proceed directly to `skills/sprint-execution.md` — do not pause for confirmation here.

## Output

New/updated `docs/sprints/SPRINT_<N>.md`, plus the `Status` column update in `PRODUCT_BACKLOG.md`. The sprint's scope is reported to the user later as part of the Sprint Report, not asked about now.

## Guardrails

- Don't split or re-estimate stories during planning — that's grooming (`skills/backlog-grooming.md`); if a pulled story turns out oversized once execution starts, that's a mid-sprint failure handled by `skills/sprint-execution.md` step (e).
- Don't wait for human sign-off before starting execution — the sprint plan is provisional and gets validated by outcomes, then reported at the end.
