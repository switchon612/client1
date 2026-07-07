# Skill: Sprint Report (the human touchpoint)

Use when: every story in the current sprint has reached `Done`, `Blocked`, or explicit deferral (`skills/sprint-execution.md`).

This is the **only** point in the entire Scrum loop where you talk to the human user. Everything else — planning, implementation, review, testing, backlog repair — happens agent-only.

## Steps

1. Pull the sprint's committed stories from `docs/sprints/SPRINT_<N>.md` and their final `Status` from `PRODUCT_BACKLOG.md`.
2. Classify each: **Done** (reviewer-verified Pass), **Blocked** (failed repeatedly, see `skills/sprint-execution.md` step e.3), or **Deferred** (explicitly pushed back to `Backlog` for a later sprint, with reason).
3. Run an internal retro (`skills/retrospective-facilitation.md`) over this sprint's execution — what went well, what didn't, action items — and fold it into the report rather than treating it as a separate ceremony. Apply any backlog-changing action items immediately via `skills/backlog-grooming.md` before finalizing the report.
4. Compute points delivered vs. planned (velocity data point) and append a "Result" section to `docs/sprints/SPRINT_<N>.md` containing: done/blocked/deferred breakdown, points delivered, velocity, and the retro.
5. Run `scripts/backlog_stats.sh` to get fresh totals and confirm `PRODUCT_BACKLOG.md`'s top-line summary is current.
6. Check whether any non-Done item remains anywhere in `PRODUCT_BACKLOG.md`:
   - If yes: present the report and explicitly ask the user for approval to start the next sprint.
   - If no: present the report and state that the Product Backlog is fully Done — no further sprint is needed unless the user adds new scope.
7. **Stop and wait for the user's response.** Do not start `skills/sprint-planning.md` for the next sprint until the user approves.

## Report format (present to the user)

```
## Sprint <N> Report

**Goal:** <the sprint goal from SPRINT_<N>.md>

**Done (<n> stories, <p> points):** CS-.., CS-..
**Blocked (<n>):** CS-.. — <reason>
**Deferred (<n>):** CS-.. — <reason>

**Velocity:** <points delivered> / <points planned>

**What went well:** ...
**What didn't go well:** ...
**Action items (already applied to PRODUCT_BACKLOG.md):** ...

**Next:** <either "requesting approval to start Sprint N+1" or "backlog fully Done">
```

## Guardrails

- Don't soften or omit Blocked/failed stories — the report's value is honesty, not a clean-looking summary.
- If the user pushes back or asks for changes instead of approving: apply the changes (to the backlog, the sprint doc, or the report), then present the updated report and ask again. Never proceed to the next sprint without an explicit approval.
