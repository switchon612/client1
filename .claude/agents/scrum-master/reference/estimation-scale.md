# Reference: Fibonacci Estimation Scale (this codebase)

Rough calibration based on the initial backlog (`PRODUCT_BACKLOG.md`) — use as anchors for relative sizing, not as a rigid formula.

| Points | Typical shape | Example from the backlog |
|--------|----------------|---------------------------|
| 1 | Trivial, single file, no new tests beyond a trivial assertion | — |
| 2 | Small, single-layer change, config/manifest-style | CS-2 vcpkg dependency manifest |
| 3 | Single-layer feature with straightforward tests | CS-1 CMake project skeleton, CS-16 FPS control UI |
| 5 | Single-layer but non-trivial logic, or crosses UI+state | CS-5 Connect to server, CS-20 client error messages |
| 8 | Crosses client/server or involves an external library integration (Qt, OpenCV, RTSP stack) with real protocol/timing complexity | CS-9 multi-client connection acceptance, CS-12 RTSP client stream reception, CS-18 server FPS/Resolution command processing |
| 13 | Should not stay at 13 — split per `skills/estimation.md` before it enters a sprint | (none should remain in the backlog at this size) |

## Signals to bump an estimate up one notch

- Touches a "Needs Clarification" area in `PRODUCT_BACKLOG.md` §5.
- Requires new test infrastructure (mocks/fakes), not just new test cases.
- Spans more than one epic.

## Signals to bump down

- A near-identical story already shipped (precedent exists in the codebase).
- Pure configuration/documentation with no new runtime code.
