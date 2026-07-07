# Reference: Scrum Glossary (project-scoped)

Generic Scrum Guide terms, narrowed to how they're used on this project.

| Term | Meaning here |
|------|--------------|
| Product Backlog | `PRODUCT_BACKLOG.md` at repo root — the single ordered list of everything that might be built. |
| Backlog Item / Story | One `CS-N` entry: user story + acceptance criteria + points + priority. |
| Epic | A grouping of stories mirroring a structural area of the system (Client, Server, Streaming/RTSP, etc.) — see `PRODUCT_BACKLOG.md` §2. Not a story itself; never given points directly. |
| Sprint | A time-box of committed work selected autonomously by `scrum-master` (`skills/sprint-planning.md`), documented in `docs/sprints/SPRINT_<N>.md`. |
| Sprint Backlog | The committed-stories table inside a given `SPRINT_<N>.md`. |
| Sprint Goal | One-sentence outcome statement for a sprint — not a list of ticket IDs. |
| Handoff | A Scrum Master → `developer` or Scrum Master → `reviewer` invocation (Agent tool) with a self-contained work package. See `skills/sprint-execution.md`. |
| Definition of Ready (DoR) | Bar a story must meet before it can be pulled into a sprint — see `reference/invest-and-dor-dod.md`. |
| Definition of Done (DoD) | Bar a story must meet to count as delivered — defined in `instruction.md` §12, reused as-is (not redefined here). Verified by the `reviewer` agent, confirmed by `scrum-master`. |
| Blocked | Status for a story that failed the developer↔reviewer repair loop repeatedly (see `skills/sprint-execution.md` step e.3) and was set aside for a later sprint rather than looped on indefinitely. |
| Velocity | Story points actually delivered in a sprint (see `skills/sprint-report.md`). Only meaningful after 2-3 sprints of history; don't project velocity from a single data point. |
| MoSCoW | Must / Should / Could / Won't priority tiers used in the backlog index. |
| Story Points | Fibonacci-scale relative-effort unit — see `reference/estimation-scale.md`. |
| Roles (personas in stories) | End user (client operator), system administrator, developer/maintainer — the only roles grounded in `camera_surveillance_requirements.md`. Don't invent personas beyond these without a source. |
| Roles (agents running the process) | `scrum-master` (backlog + orchestration), `developer` (implementation + unit tests), `reviewer` (code review + integration/acceptance tests). No Product Owner or QA agent exists on this project — `scrum-master` covers backlog ownership and `reviewer` covers QA. |

## Human involvement

None, except approving/rejecting the Sprint Report (`skills/sprint-report.md`) between sprints. `developer` and `reviewer` never address the human user; only `scrum-master` does, and only at that one point.
