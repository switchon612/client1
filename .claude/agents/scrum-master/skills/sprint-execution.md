# Skill: Sprint Execution (developer → reviewer handoff loop)

Use when: a Sprint Backlog has just been selected (`skills/sprint-planning.md`) and its stories need to be built.

This is the core of the agent-only loop. You (scrum-master) never write or review implementation code. You delegate, verify, and repair.

## Per-story loop

For each story in the current sprint (`docs/sprints/SPRINT_<N>.md`), in dependency order:

### a. Handoff to `developer`

Invoke the `developer` agent (Agent tool, `subagent_type: "developer"`) with a self-contained prompt containing:
- The story ID(s), full user story text, and full Given/When/Then acceptance criteria (copy the current text from `PRODUCT_BACKLOG.md` — don't paraphrase from memory).
- A pointer to `instruction.md` and to the relevant existing files under `src/` it should be consistent with.
- An explicit instruction that it must report literal test run output, not a summary, and must report blockers instead of guessing.

### b. Verify the developer's report

Do not take the report at face value:
- Re-run the tests it claims passed (Bash), or at minimum inspect the test file(s) it says it added and confirm they exist and assert something real (not a vacuous `EXPECT_TRUE(true)`).
- Spot-check that the files it claims to have changed actually changed (`git diff --stat` or `git status`).
- If the developer reported a blocker instead of completing: treat this as a failure — go to step (e).

### c. Handoff to `reviewer`

Invoke the `reviewer` agent (Agent tool, `subagent_type: "reviewer"`) with:
- The same story ID(s) and acceptance criteria.
- The list of files the developer changed and its test results (from step a/b).
- Instruction to independently re-run unit tests, check `instruction.md` compliance, and execute an integration/acceptance-level check per acceptance criterion.

### d. Verify the reviewer's report

Same discipline as step (b): don't trust a bare "Pass" — check that the reviewer's report cites concrete evidence (command output, file:line) for each claim.

### e. On failure (from developer, reviewer, or your own verification)

1. Identify the root cause: ambiguous acceptance criteria, missing dependency, oversized story, or a genuine implementation bug.
2. Revise `PRODUCT_BACKLOG.md` accordingly via `skills/backlog-grooming.md` (clarify criteria / split the story / reorder a dependency).
3. Restart from step (a) for the revised story. There is no retry limit specified by the user, but if a story fails the same way three times in a row, stop looping on it, mark it `Blocked` in `PRODUCT_BACKLOG.md` with the recurring failure reason, leave it out of this sprint's Done set, and continue with the sprint's remaining stories — surface the blocked story prominently in the Sprint Report (`skills/sprint-report.md`).
4. Do not ask the user during this repair — it happens entirely within the loop.

### On success

Mark the story `Done` in `PRODUCT_BACKLOG.md`'s `Status` column once the reviewer's Pass is verified.

## When all sprint stories are Done, Blocked, or explicitly deferred

Proceed to `skills/sprint-report.md`.

## Guardrails

- Never implement or fix code yourself, even a one-line fix — send it back to `developer`. Your role is verification and orchestration, not authorship.
- Every verification step must involve you actually looking at evidence (running something, reading a diff) — a verification step that just re-reads the agent's own prose isn't verification.
