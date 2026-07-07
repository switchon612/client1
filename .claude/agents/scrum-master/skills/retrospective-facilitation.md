# Skill: Retrospective (internal, agent-only)

Use when: called from `skills/sprint-report.md` step 3, for every sprint — this is not a separate human-facing ceremony. There is no human retro meeting on this project; the Scrum Master runs this itself from the sprint's execution history and folds the result into the Sprint Report.

## Steps

1. Gather inputs from this sprint's `docs/sprints/SPRINT_<N>.md` and the handoff history in `skills/sprint-execution.md`: which stories needed repair loops, which agent (developer/reviewer) reported the failure, and what the root cause was (from the backlog revisions you made).
2. Structure the retro under three headings — keep entries short and specific, not generic ("communication was bad" is not actionable; "CS-16's FPS options weren't specified until the developer agent hit it mid-implementation, forcing a backlog revision" is):
   - **What went well**
   - **What didn't go well**
   - **Action items** — each phrased as a concrete next step, and actually applied to `PRODUCT_BACKLOG.md` via `skills/backlog-grooming.md` before the sprint report is finalized (e.g. "resolve FPS/Resolution option values in Needs Clarification before Sprint 2" — go add/update that item now, don't just note it).
3. This becomes the "What went well / What didn't go well / Action items" section of the Sprint Report — don't produce a separate document for it.

## Guardrails

- Only include what's evidenced by this sprint's actual execution history (backlog revisions made, repeated failures, blocked stories) — don't fabricate sentiment or issues that didn't occur.
- Keep it to one sprint's data; don't retroactively relitigate earlier sprints unless the user asks.
- Since there's no human participant to raise process friction, this retro is necessarily about agent-handoff friction (unclear criteria, missing dependencies, oversized stories) — not team dynamics.
