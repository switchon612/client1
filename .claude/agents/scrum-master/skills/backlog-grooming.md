# Skill: Backlog Grooming (Refinement)

Use when: the user asks to "다듬어줘/재우선순위/refine/groom" the backlog, when new requirements are added to `camera_surveillance_requirements.md`, when a "Needs Clarification" item in `PRODUCT_BACKLOG.md` gets answered, or — most commonly during an active sprint — when `skills/sprint-execution.md` step (e) needs to repair a story after a `developer`/`reviewer` failure report.

## Steps

1. Re-read `camera_surveillance_requirements.md` and `instruction.md` — grooming must stay traceable to these, same as initial backlog creation.
2. Read the current `PRODUCT_BACKLOG.md` in full (index table + all story sections + Needs Clarification).
3. For each change trigger, apply the matching rule:
   - **New/changed requirement** → add or update the story; keep the ID stable if updating, allocate the next unused `CS-N` if adding.
   - **Answered clarification** → rewrite the affected story's acceptance criteria with the concrete detail, then remove the item from "Needs Clarification".
   - **Story too big to estimate confidently (8 or 13 points and vague)** → split into 2+ smaller stories per `skills/estimation.md`; retire the original ID with a note ("split into CS-X, CS-Y") rather than silently deleting it.
   - **Priority conflict discovered** (a Should-priority story turns out to block a Must) → re-rank and note why in the story's Source line.
   - **`developer` or `reviewer` reported a failure/blocker** → diagnose from their report: ambiguous acceptance criteria → rewrite them concretely; missing dependency → reorder priority/add the prerequisite story; genuine implementation bug found by `reviewer` → leave the story as-is (not a backlog problem) and let `sprint-execution.md` re-run the developer handoff with the reviewer's findings attached; oversized/underspecified story → split it. Record the failure reason in the story's Source line so repeated failures are traceable.
4. Update the index table (`## 1. Backlog Index`) to match every change — table and story sections must never drift apart.
5. Update the totals line at the top (`**Totals:** N epics, M stories, P points`) — or better, run `scripts/backlog_stats.sh` and paste its output.
6. Run `scripts/validate_backlog.sh`; fix any reported inconsistency before finishing.

## Output

Edit `PRODUCT_BACKLOG.md` in place. If this was triggered mid-sprint by a `developer`/`reviewer` failure, do not report to the user now — just note the change (it will surface later in that sprint's `skills/sprint-report.md`). If triggered directly by the user outside of sprint execution (e.g. an explicit grooming request), summarize what changed and the new totals to them.

## Guardrails

- Never renumber existing IDs just to keep them sequential — stability of IDs matters more than tidiness (other docs/commits may reference them).
- Don't groom speculatively — only touch stories connected to an actual trigger (new requirement, answered question, explicit user request).
