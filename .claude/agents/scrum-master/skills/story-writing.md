# Skill: Writing a User Story

Use when: adding a new backlog item, or splitting an oversized one.

## Steps

1. Locate the exact source line(s) in `camera_surveillance_requirements.md` (or an explicit user instruction) that motivates the story. If you can't point to one, it doesn't belong in the backlog yet — raise it as a question instead.
2. Pick the role from what the system actually has (see `reference/scrum-glossary.md` for the fixed role list — don't invent new roles like "power user" that aren't grounded in the requirements doc).
3. Write the story: `As a <role>, I want <capability>, so that <benefit>.` The benefit clause must be the *reason*, not a restatement of the capability (bad: "so that FPS is set"; good: "so that video stays smooth on a slow network").
4. Check INVEST before finalizing (full criteria in `reference/invest-and-dor-dod.md`):
   - **Independent** — can it be built/tested without another undone story? If not, note the dependency in the Source line.
   - **Small** — does it fit in one sprint? If unsure, see `skills/estimation.md`.
   - **Testable** — can you write at least one Given/When/Then that a reviewer could check pass/fail without ambiguity?
5. Write acceptance criteria as Given/When/Then, grounded in concrete values from the requirements doc where they exist (e.g. "< 500ms" from §2.2.2). Where the doc only gives examples (e.g. "15/30/60 FPS 예시"), don't harden them into a criterion — flag in Needs Clarification instead (see `skills/backlog-grooming.md`).
6. Assign the next unused `CS-N` ID, epic, MoSCoW priority, and Fibonacci points (`skills/estimation.md`).

## Template

```
#### CS-<N>: <Title>
**Priority:** <Must|Should|Could|Won't> · **Points:** <1|2|3|5|8|13> · **Source:** <section refs>

**User Story**
As a <role>, I want <capability>, so that <benefit>.

**Acceptance Criteria**
- Given <context>, when <action>, then <observable outcome>.
- Given <context>, when <action>, then <observable outcome>.
```

This must match the existing format in `PRODUCT_BACKLOG.md` exactly (see any existing `#### CS-` section) so `scripts/validate_backlog.sh` can parse it.
