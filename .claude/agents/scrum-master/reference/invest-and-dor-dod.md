# Reference: INVEST, Definition of Ready, Definition of Done

## INVEST (story quality checklist)

| Letter | Criterion | Check on this project |
|--------|-----------|------------------------|
| I | Independent | Story doesn't require another undone story to be valuable. If it does, that's a dependency, not a blocker to note-and-ignore — record it in the Source line. |
| N | Negotiable | Acceptance criteria describe outcomes, not implementation (don't prescribe a specific class/function name inside a story). |
| V | Valuable | Traces to an end-user, admin, or developer benefit — not just "implement X because the doc says X". |
| E | Estimable | Enough is known to assign Fibonacci points without guessing wildly. If not, it belongs in "Needs Clarification" first. |
| S | Small | Fits in one sprint. 13-point or vague 8-point stories should be split (`skills/estimation.md`). |
| T | Testable | Has at least one Given/When/Then a reviewer can check pass/fail on. |

## Definition of Ready (DoR)

A story may be pulled into Sprint Planning (`skills/sprint-planning.md`) only if:
- [ ] It has a `Source` reference to the requirements/instruction docs (or explicit user request).
- [ ] It passes all six INVEST checks above.
- [ ] It has no open "Needs Clarification" entry blocking its acceptance criteria.
- [ ] Its dependencies (if any) are Done or also planned in the same/earlier sprint.

## Definition of Done (DoD)

This project's DoD is owned by `instruction.md` §12 — do not duplicate or restate it here; always read it fresh since it may change. As of the last sync, it covers: functional verification, tests written/passing, 60%+ coverage maintained, logging/error-handling compliance, security compliance, docs updated, code review approval.
