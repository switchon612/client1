# Skill: Estimation

Use when: assigning story points to a new story, or re-estimating one during grooming.

Full scale reference (what each number tends to mean in this codebase): `reference/estimation-scale.md`.

## Steps

1. Compare the story to an already-estimated story of similar shape in `PRODUCT_BACKLOG.md` first — relative sizing beats estimating from nothing.
2. Consider three cost drivers, not just "how much code":
   - **Uncertainty** — does it touch an area flagged in "Needs Clarification"? If so, bias upward or flag that the estimate will move once clarified.
   - **Cross-layer span** — per `instruction.md` §1.1, a story touching client UI + RTSP + server is inherently larger than one confined to a single layer.
   - **Test burden** — per `instruction.md` §7, a story needs accompanying tests; factor that work in, don't estimate implementation only.
3. Assign from the Fibonacci set: 1, 2, 3, 5, 8, 13.
4. **If the estimate lands on 13, or on 8 with real uncertainty**: split the story before finalizing rather than recording a large number. A split is two or more stories each independently valuable and testable (INVEST "Independent"/"Small") — not an arbitrary chop. Typical split axes for this project: by layer (client vs. server half of a feature), by happy-path vs. error-handling, or by protocol operation (e.g. connect vs. disconnect).
5. Record the final point value in the story's `**Points:**` field. If a split happened, note it in both new stories' Source line ("split from CS-N").

## Guardrails

- Points measure relative effort/complexity, not calendar time — don't convert to hours/days for the user unless they ask, and if they do, caveat that it's a rough translation.
- Don't re-estimate a story mid-sprint just because it turned out harder than expected — that's a sprint learning for the retro (`skills/retrospective-facilitation.md`), not a backlog edit.
