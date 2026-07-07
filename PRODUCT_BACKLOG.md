# Product Backlog — Camera Surveillance System

Source of truth: `camera_surveillance_requirements.md` (v1.0, 2026-07-07) and `instruction.md`. Every item below traces to a specific line/section of the requirements document; engineering constraints (layering, naming, logging, threading, security) come from `instruction.md`. This is the **first backlog** produced for the project (initial Scrum adoption) — treat priorities and estimates as a first pass to be confirmed/re-estimated by the team during Sprint Planning and refined each grooming session.

Story points use the Fibonacci scale (1, 2, 3, 5, 8, 13). Priority uses MoSCoW (Must / Should / Could / Won't). No "Won't" items were identified — nothing in the source documents is explicitly declared out of scope.

**Totals:** 10 epics, 54 stories, 201 story points.

---

## 1. Backlog Index

Sorted by priority tier (Must → Should → Could), and within each tier by build/technical dependency order (Foundation → Client → Server → Streaming/RTSP → Control Commands → Error Handling & Logging → Testing → Security → Deployment/Docker → Documentation).

| ID | Title | Epic | Priority | Points | Status |
|----|-------|------|----------|--------|--------|
| CS-1 | CMake project & directory structure | Foundation & Project Setup | Must | 3 | Done |
| CS-2 | vcpkg dependency manifest | Foundation & Project Setup | Must | 2 | Done |
| CS-3 | Common logging system | Foundation & Project Setup | Must | 3 | Done |
| CS-4 | Basic Qt main window skeleton | Foundation & Project Setup | Must | 3 | Done |
| CS-5 | Connect to server (address/port) | Client | Must | 5 | Backlog |
| CS-6 | Disconnect from server (normal + forced) | Client | Must | 3 | Backlog |
| CS-7 | Address/port/auth input fields | Client | Must | 2 | Backlog |
| CS-9 | Multi-client connection acceptance | Server | Must | 8 | Backlog |
| CS-10 | Connection request accept/reject logic | Server | Must | 3 | Backlog |
| CS-12 | RTSP client stream reception | Streaming / RTSP | Must | 8 | Backlog |
| CS-13 | Real-time video display via OpenCV | Streaming / RTSP | Must | 5 | Backlog |
| CS-14 | Server RTSP session handling | Streaming / RTSP | Must | 8 | Backlog |
| CS-15 | Server H.264 encoding pipeline | Streaming / RTSP | Must | 8 | Backlog |
| CS-16 | FPS control UI | Control Commands | Must | 3 | Backlog |
| CS-17 | Resolution control UI | Control Commands | Must | 3 | Backlog |
| CS-18 | Server FPS/Resolution command processing | Control Commands | Must | 8 | Backlog |
| CS-19 | Client displays control command result | Control Commands | Must | 3 | Backlog |
| CS-20 | Client error messages for failure conditions | Error Handling & Logging | Must | 5 | Backlog |
| CS-23 | Server error logging | Error Handling & Logging | Must | 2 | Backlog |
| CS-24 | Unit tests — RTSP client/server communication | Testing | Must | 5 | Backlog |
| CS-25 | Unit tests — frame processing logic | Testing | Must | 3 | Backlog |
| CS-26 | Unit tests — FPS/Resolution setting logic | Testing | Must | 3 | Backlog |
| CS-27 | Integration test — client-server connection | Testing | Must | 3 | Backlog |
| CS-28 | Integration test — real-time video stream | Testing | Must | 5 | Backlog |
| CS-29 | Integration test — control command send/receive | Testing | Must | 3 | Backlog |
| CS-34 | 60%+ code coverage gate in CTest/CI | Testing | Must | 3 | Backlog |
| CS-38 | Input validation (buffer overflow prevention) | Security | Must | 5 | Backlog |
| CS-39 | Memory safety verification (Valgrind/ASan) | Security | Must | 3 | Backlog |
| CS-41 | Dockerfile for server/client | Deployment / Docker | Must | 5 | Backlog |
| CS-48 | Installation guide | Documentation | Must | 2 | Backlog |
| CS-8 | Connection & stream status indicators | Client | Should | 5 | Backlog |
| CS-11 | Client connection state monitoring | Server | Should | 3 | Backlog |
| CS-21 | Server client-connection logging | Error Handling & Logging | Should | 2 | Backlog |
| CS-22 | Server stream transmission status logging | Error Handling & Logging | Should | 3 | Backlog |
| CS-30 | Integration test — error scenarios | Testing | Should | 3 | Backlog |
| CS-31 | Performance test — concurrent clients (≥10) | Testing | Should | 5 | Backlog |
| CS-32 | Performance test — network latency/loss | Testing | Should | 5 | Backlog |
| CS-33 | Performance test — CPU/memory & stream quality | Testing | Should | 5 | Backlog |
| CS-36 | Client authentication mechanism | Security | Should | 8 | Backlog |
| CS-37 | Encrypted control command transmission | Security | Should | 5 | Backlog |
| CS-42 | Standalone client binary packaging | Deployment / Docker | Should | 2 | Backlog |
| CS-43 | Standalone server binary packaging | Deployment / Docker | Should | 2 | Backlog |
| CS-44 | Architecture diagram documentation | Documentation | Should | 2 | Backlog |
| CS-45 | API documentation via Doxygen | Documentation | Should | 3 | Backlog |
| CS-46 | CMake build guide | Documentation | Should | 2 | Backlog |
| CS-47 | vcpkg dependency setup documentation | Documentation | Should | 2 | Backlog |
| CS-49 | Usage guide / user manual | Documentation | Should | 3 | Backlog |
| CS-50 | Troubleshooting guide | Documentation | Should | 2 | Backlog |
| CS-51 | Docker execution guide | Documentation | Should | 2 | Backlog |
| CS-53 | Development environment setup guide | Documentation | Should | 2 | Backlog |
| CS-35 | Evaluate RTSPS (RTSP over TLS) feasibility | Security | Could | 3 | Backlog |
| CS-40 | Access control & permission management | Security | Could | 5 | Backlog |
| CS-52 | Code style guide documentation | Documentation | Could | 1 | Backlog |
| CS-54 | CONTRIBUTING.md | Documentation | Could | 1 | Backlog |

---

## 2. Epics

1. **Foundation & Project Setup** — Phase 1 scaffolding (§4, §11): build system, dependency management, shared logging, base UI shell.
2. **Client** — §2.1.1, §2.2.1: connect/disconnect and connection-configuration UI (excludes streaming and FPS/Resolution control, which have their own epics).
3. **Server** — §3.1.1: client connection management (multi-client accept, admission, state).
4. **Streaming / RTSP** — §2.1.2, §3.1.2, §5.3: RTSP/H.264 video path on both client and server.
5. **Control Commands** — §2.1.3, §3.1.3: FPS/Resolution remote control round-trip.
6. **Error Handling & Logging** — §2.1.4, §3.1.4: user-facing error feedback and server-side logging.
7. **Testing** — §8: unit, integration, performance testing and the coverage gate.
8. **Security** — §9: communication and system security.
9. **Deployment / Docker** — §4.6, §5.1, §5.2: containerized and standalone deployment.
10. **Documentation** — §10: technical, user, and developer documentation.

---

## 3. Stories

### Epic: Foundation & Project Setup

#### CS-1: CMake project & directory structure
**Priority:** Must · **Points:** 3 · **Source:** §4.4, §11, instruction.md §2

**User Story**
As a developer/maintainer, I want a CMake-based project skeleton that matches the standard directory layout, so that the codebase builds consistently and new modules have an obvious home.

**Acceptance Criteria**
- Given a fresh clone, when I run `mkdir build && cd build && cmake .. && make`, then the project configures and builds without errors.
- Given the repository tree, when I inspect it, then it contains `src/common/`, `src/client/ui/`, `src/client/rtsp/`, `src/server/rtsp/`, `src/server/camera/`, `tests/`, and `docs/` exactly as specified in requirements §11.
- Given the top-level `CMakeLists.txt`, when a new target is added, then `client`, `server`, and `tests` are each configured via `add_subdirectory()` per instruction.md §4.3.

#### CS-2: vcpkg dependency manifest
**Priority:** Must · **Points:** 2 · **Source:** §4.5 · **Sprint 1 rework:** reviewer found `vcpkg.json`'s `qt5-base` `features: ["widgets"]` references a non-existent port feature (`vcpkg install --dry-run` fails at resolution — Widgets ships unconditionally in the vcpkg `qt5-base` port, unlike Qt6's `qtbase[widgets]`). Fix: drop the `features` array. Re-verify with `vcpkg install --dry-run --x-manifest-root=. --x-install-root=<tmp>` (seconds, no full build needed) before re-reporting Done.

**User Story**
As a developer, I want a `vcpkg.json` manifest declaring Qt5/Qt6, OpenCV, Live555/ffmpeg, and Google Test, so that dependency installation is reproducible across machines.

**Acceptance Criteria**
- Given vcpkg is installed, when I run vcpkg in manifest mode against `vcpkg.json`, then Qt, OpenCV, an RTSP/H.264 library (Live555 or ffmpeg), and Google Test install without version conflicts.
- Given the manifest, when a teammate clones the repo on a fresh Ubuntu 20.04 machine, then no additional undocumented packages are required beyond what §4.5 lists.

#### CS-3: Common logging system
**Priority:** Must · **Points:** 3 · **Source:** §2.1.4, §3.1.4, §4.7; instruction.md §5

**User Story**
As a developer, I want a shared logging module in `src/common` exposing `LOG_INFO`/`LOG_WARN`/`LOG_ERROR` macros, so that client and server code can log consistently instead of calling `std::cout`/`printf` directly.

**Acceptance Criteria**
- Given the `camsurv_common` library is linked, when any component calls `LOG_ERROR("[session=" + id + "] message")`, then the message is written with a severity level and the supplied context, without invoking `std::cout`/`printf` directly.
- Given the logging module, when it is used from both `client` and `server` targets, then it introduces no dependency on either (per instruction.md §1.1 layering rule).

#### CS-4: Basic Qt main window skeleton
**Priority:** Must · **Points:** 3 · **Source:** §2.2.1 (Phase 1 milestone: "기본 Qt UI 작성")

**User Story**
As an end user (client operator), I want a basic application window with a video area, control panel, and status bar, so that there is a UI foundation for connection and playback features to attach to.

**Acceptance Criteria**
- Given the client application launches, when the main window opens, then it shows a central video playback area, a bottom control panel, and a bottom status bar (§2.2.1 layout).
- Given `instruction.md` §1.1, when the main window is implemented, then its UI code does not directly include RTSP/network headers (communication only via signal/slot or callback interface).

---

### Epic: Client

#### CS-5: Connect to server
**Priority:** Must · **Points:** 5 · **Source:** §2.1.1, §2.2.2

**User Story**
As an end user, I want to enter a server address and port and click Connect, so that I can begin receiving a video stream from a remote camera.

**Acceptance Criteria**
- Given valid address/port values entered, when I click Connect, then the UI immediately (< 500 ms) shows a "connecting" state without blocking, and the connection proceeds asynchronously (instruction.md §1.2).
- Given the connection attempt completes, when it succeeds, then the UI shows a "connected" status; when it fails, then the UI shows a "connection failed" status.
- Given an already-active connection, when I click Connect again, then the client does not open a duplicate session.

#### CS-6: Disconnect from server (normal and forced)
**Priority:** Must · **Points:** 3 · **Source:** §2.1.1

**User Story**
As an end user, I want to disconnect an active connection, either gracefully or forcibly, so that I can stop the stream and release resources.

**Acceptance Criteria**
- Given an active connection, when I click Disconnect, then the client performs an orderly RTSP teardown and releases sockets/decoder resources, with UI feedback within 500 ms.
- Given a graceful disconnect that does not complete within a bounded timeout, when the user requests it, then the client force-closes the connection and resets to a "disconnected" state.

#### CS-7: Server address/port/auth input fields
**Priority:** Must · **Points:** 2 · **Source:** §2.2.1

**User Story**
As an end user, I want input fields for server address (text box), port (spin box), and optional authentication info, so that I can configure connection parameters before connecting.

**Acceptance Criteria**
- Given the control panel, when it renders, then it contains a text field for server address and a numeric spin box for port with a valid port-range constraint (1–65535).
- Given the optional authentication field, when no credentials are provided, then Connect still proceeds (auth is optional per §2.2.1); when credentials are entered, then they are passed to the connection attempt.
- *(Exact authentication field content/format is flagged — see Needs Clarification.)*

#### CS-8: Connection & stream status indicators
**Priority:** Should · **Points:** 5 · **Source:** §2.1.4 ("상태 표시")

**User Story**
As an end user, I want to see connection state, data sent/received volume, and current FPS/resolution, so that I can monitor stream health at a glance.

**Acceptance Criteria**
- Given an active session, when the status bar refreshes, then it displays "Connected"/"Disconnected", cumulative or rate-based data volume, and the currently active FPS and resolution.
- Given the connection drops, when the client detects it, then the status indicator updates to "Disconnected" without requiring a manual refresh.

---

### Epic: Server

#### CS-9: Multi-client connection acceptance
**Priority:** Must · **Points:** 8 · **Source:** §3.1.1, §8.3 ("동시 클라이언트 연결 최소 10개")

**User Story**
As a system administrator, I want the server to accept multiple simultaneous client connections, so that more than one operator can view the camera feed at once.

**Acceptance Criteria**
- Given the server is running, when at least 10 clients connect concurrently, then all 10 establish and maintain independent sessions without one client's connection affecting another's.
- Given concurrent client sessions, when one client disconnects, then the remaining sessions continue streaming unaffected.

#### CS-10: Connection request accept/reject logic
**Priority:** Must · **Points:** 3 · **Source:** §3.1.1 ("접속 요청 수락/거절")

**User Story**
As a system administrator, I want the server to explicitly accept or reject incoming connection requests, so that invalid or over-capacity requests are handled predictably instead of silently hanging.

**Acceptance Criteria**
- Given a valid connection request within capacity, when it arrives, then the server accepts it and begins session setup.
- Given a malformed request or the server at capacity, when a request arrives, then the server rejects it with an explicit response rather than timing out silently.

#### CS-11: Client connection state monitoring
**Priority:** Should · **Points:** 3 · **Source:** §3.1.1 ("연결 상태 모니터링")

**User Story**
As a system administrator, I want the server to track the live/idle/disconnected state of each client session, so that connection health is observable for operations and logging.

**Acceptance Criteria**
- Given active sessions, when the server's internal state is queried (e.g., for logging or diagnostics), then each session reports its current state (active/idle/disconnected).
- Given a client that stops responding, when a liveness check fails, then the server transitions that session's state to "disconnected" and frees its resources.

---

### Epic: Streaming / RTSP

#### CS-12: RTSP client stream reception
**Priority:** Must · **Points:** 8 · **Source:** §2.1.2, §5.3

**User Story**
As an end user, I want the client to receive an H.264 video stream from the server over RTSP, so that I can view the live camera feed.

**Acceptance Criteria**
- Given a successful Connect (CS-5), when the server begins streaming H.264 over RTSP, then `src/client/rtsp` receives and decodes the stream on a worker thread, never on the Qt UI thread (instruction.md §1.2).
- Given a stream interruption (e.g., dropped packets), when it occurs, then the RTSP client surfaces an error condition to the UI layer via signal/slot rather than crashing.

#### CS-13: Real-time video display via OpenCV
**Priority:** Must · **Points:** 5 · **Source:** §2.1.2 ("OpenCV를 이용한 비디오 프레임 처리")

**User Story**
As an end user, I want received frames processed with OpenCV and displayed in real time in the main video area, so that I can watch the live surveillance feed.

**Acceptance Criteria**
- Given decoded frames from the RTSP client (CS-12), when a new frame arrives, then it is processed via OpenCV and rendered into the central video widget without blocking the UI thread.
- Given a sustained stream, when frames are displayed, then rendering keeps pace with the configured frame rate without unbounded buffering/backlog.

#### CS-14: Server RTSP session handling
**Priority:** Must · **Points:** 8 · **Source:** §3.1.2 ("RTSP 서버 구현 또는 통합")

**User Story**
As a system administrator, I want the server to implement or integrate an RTSP server, so that clients can establish standard RTSP sessions to receive the camera feed.

**Acceptance Criteria**
- Given the server is running with a camera source configured, when a client issues RTSP DESCRIBE/SETUP/PLAY requests, then the server responds per the RTSP protocol and begins streaming.
- Given an active session, when the client issues TEARDOWN (or disconnects, CS-6), then the server cleanly releases the session's resources.

#### CS-15: Server H.264 encoding pipeline
**Priority:** Must · **Points:** 8 · **Source:** §3.1.2 ("H.264 비디오 인코딩", "설정된 Frame Rate/Resolution에 따른 스트림 제공"), §5.3

**User Story**
As a system administrator, I want the server to encode the camera feed as H.264 at the currently configured frame rate and resolution, so that connected clients receive a stream matching their requested settings.

**Acceptance Criteria**
- Given a target FPS/resolution configuration, when the server encodes and transmits the stream, then the output conforms to H.264 and to the configured FPS/resolution.
- Given the minimum bandwidth reference in §5.3 (≥5 Mbps at 1080p/30fps), when the server streams at that profile, then observed bandwidth usage falls within that expectation (validated in CS-32/CS-33).

---

### Epic: Control Commands

#### CS-16: FPS control UI
**Priority:** Must · **Points:** 3 · **Source:** §2.1.3, §2.2.1 ("FPS 조절 슬라이더/콤보박스")

**User Story**
As an end user, I want a slider or combo box to select the frame rate, so that I can trade off video smoothness against network bandwidth.

**Acceptance Criteria**
- Given a connected session, when I select an FPS option from the control, then the client sends an FPS-change command to the server and gives immediate (< 500 ms) UI feedback that the request is in flight.
- *(Exact selectable FPS values are flagged — §2.1.3 gives 15/30/60 as examples only; see Needs Clarification.)*

#### CS-17: Resolution control UI
**Priority:** Must · **Points:** 3 · **Source:** §2.1.3, §2.2.1 ("Resolution 선택 콤보박스")

**User Story**
As an end user, I want a combo box to select video resolution, so that I can optimize for my display or network conditions.

**Acceptance Criteria**
- Given a connected session, when I select a resolution option, then the client sends a resolution-change command to the server and gives immediate (< 500 ms) UI feedback that the request is in flight.
- *(Exact selectable resolution values are flagged — §2.1.3 gives 480p/720p/1080p as examples only; see Needs Clarification.)*

#### CS-18: Server FPS/Resolution command processing
**Priority:** Must · **Points:** 8 · **Source:** §3.1.3

**User Story**
As a system administrator, I want the server to receive FPS/Resolution change commands from a client, apply them to the active stream, and respond with the outcome, so that remote stream control actually takes effect.

**Acceptance Criteria**
- Given a connected client sends a valid FPS or Resolution change command, when the server processes it, then the server reconfigures the encoding pipeline (CS-15) accordingly and returns a success response.
- Given an invalid or unsupported value is requested, when the server processes it, then it rejects the command and returns a failure response with a reason, without disrupting the existing stream.

#### CS-19: Client displays control command result
**Priority:** Must · **Points:** 3 · **Source:** §2.1.3, §2.2.2 ("제어 명령 응답 시간 < 500ms")

**User Story**
As an end user, I want to see whether my FPS/Resolution change request succeeded or failed, so that I know whether the setting actually took effect.

**Acceptance Criteria**
- Given the server responds to a control command (CS-18), when the client receives the response, then the status bar/control reflects the applied setting (or reverts to the previous value on failure).
- Given the round trip completes, when measured, then the perceived UI response (initial feedback, not necessarily full network round-trip) is under 500 ms per §2.2.2.

---

### Epic: Error Handling & Logging

#### CS-20: Client error messages for failure conditions
**Priority:** Must · **Points:** 5 · **Source:** §2.1.4

**User Story**
As an end user, I want clear error messages when something goes wrong, so that I understand why the stream stopped or a command failed.

**Acceptance Criteria**
- Given a network connection failure, when it occurs, then the client displays a user-facing message distinct from internal log detail (instruction.md §5).
- Given a server response timeout, when it occurs, then the client displays a timeout-specific message.
- Given an invalid/unsupported stream format from the server, when detected, then the client displays a format-error message instead of crashing or showing a blank video area.
- Given a "no permission" condition (e.g., rejected by CS-10 or a future auth check), when it occurs, then the client displays a permission-denied message.

#### CS-21: Server client-connection logging
**Priority:** Should · **Points:** 2 · **Source:** §3.1.4 ("클라이언트 접속 로그")

**User Story**
As a system administrator, I want every client connect/disconnect event logged, so that I can audit who accessed the system and when.

**Acceptance Criteria**
- Given a client connects or disconnects, when the event occurs, then the server logs the client address, session ID, and timestamp via the common logging module (CS-3).

#### CS-22: Server stream transmission status logging
**Priority:** Should · **Points:** 3 · **Source:** §3.1.4 ("스트림 전송 상태 로그")

**User Story**
As a system administrator, I want the server to log stream start/stop and health events per session, so that I can diagnose streaming problems after the fact.

**Acceptance Criteria**
- Given an active session, when streaming starts or stops, then the server logs the event with session context.
- Given a stream health issue (e.g., encoder stall, dropped frames), when detected, then it is logged with enough context to correlate to the affected session.

#### CS-23: Server error logging
**Priority:** Must · **Points:** 2 · **Source:** §3.1.4 ("에러 발생 로그"); instruction.md §5

**User Story**
As a developer/maintainer, I want all server-side errors logged with session context before being surfaced to any client, so that issues are debuggable in production.

**Acceptance Criteria**
- Given any handled error condition on the server (RTSP failure, encoding failure, invalid command), when it occurs, then it is logged via `LOG_ERROR` with session/context information before any client-facing response is sent (instruction.md §5).

---

### Epic: Testing

#### CS-24: Unit tests — RTSP client/server communication
**Priority:** Must · **Points:** 5 · **Source:** §8.1

**User Story**
As a developer/maintainer, I want unit tests covering RTSP client/server communication, so that regressions in session setup/teardown are caught automatically.

**Acceptance Criteria**
- Given the RTSP client and server components, when unit tests run under Google Test with network I/O mocked/faked (instruction.md §7), then session establishment, command exchange, and teardown paths are covered.

#### CS-25: Unit tests — frame processing logic
**Priority:** Must · **Points:** 3 · **Source:** §8.1 ("프레임 처리 로직")

**User Story**
As a developer/maintainer, I want unit tests for frame decoding/processing logic, so that changes to the video pipeline don't silently break frame handling.

**Acceptance Criteria**
- Given representative encoded frame inputs, when the frame-processing unit tests run, then correct decoding/OpenCV-processing behavior is verified, including at least one malformed-frame case.

#### CS-26: Unit tests — FPS/Resolution setting logic
**Priority:** Must · **Points:** 3 · **Source:** §8.1 ("설정 변경 로직")

**User Story**
As a developer/maintainer, I want unit tests for the FPS/Resolution setting-change logic, so that control-command handling (CS-18) is verified in isolation.

**Acceptance Criteria**
- Given valid and invalid FPS/Resolution values, when the setting-change logic is unit tested, then valid values are applied and invalid values are rejected with the expected error path.

#### CS-27: Integration test — client-server connection
**Priority:** Must · **Points:** 3 · **Source:** §8.2 ("클라이언트-서버 연결 테스트")

**User Story**
As a developer/maintainer, I want an integration test that connects a real client to a real server, so that the end-to-end connect/disconnect flow is verified beyond unit-level mocks.

**Acceptance Criteria**
- Given a running server instance, when a client executes Connect then Disconnect against it, then both operations succeed and are verified via observable state (session count, logs).

#### CS-28: Integration test — real-time video stream
**Priority:** Must · **Points:** 5 · **Source:** §8.2 ("실시간 비디오 스트림 테스트")

**User Story**
As a developer/maintainer, I want an integration test that streams real video end-to-end, so that RTSP/H.264 interoperability between client and server is verified.

**Acceptance Criteria**
- Given a connected client and streaming server, when video flows for a sustained period, then the client receives and decodes frames without protocol errors, verified by frame-count/continuity assertions.

#### CS-29: Integration test — control command send/receive
**Priority:** Must · **Points:** 3 · **Source:** §8.2 ("제어 명령 송수신 테스트")

**User Story**
As a developer/maintainer, I want an integration test for the FPS/Resolution control round trip, so that CS-16–CS-19 work together correctly against a real server.

**Acceptance Criteria**
- Given a connected client, when it sends an FPS or Resolution change command to a real server, then the server applies it and the client receives and reflects the confirmation.

#### CS-30: Integration test — error scenarios
**Priority:** Should · **Points:** 3 · **Source:** §8.2 ("에러 시나리오 테스트")

**User Story**
As a developer/maintainer, I want integration tests covering error scenarios (network failure, timeout, invalid stream, permission denial), so that CS-20's client-facing error handling is verified end-to-end.

**Acceptance Criteria**
- Given each error scenario from §2.1.4 is simulated (e.g., server unreachable, artificial timeout, corrupted stream), when the client encounters it, then the corresponding error message from CS-20 is shown and the client recovers to a stable disconnected state.

#### CS-31: Performance test — concurrent clients
**Priority:** Should · **Points:** 5 · **Source:** §8.3 ("동시 클라이언트 연결 최소 10개")

**User Story**
As a developer/maintainer, I want a performance test with at least 10 concurrent clients, so that CS-9's multi-client capability is validated under load.

**Acceptance Criteria**
- Given 10 or more simulated clients connecting simultaneously, when the test runs, then all sessions stream successfully and the server remains stable (no crash, no dropped sessions beyond configured capacity).

#### CS-32: Performance test — network latency/loss
**Priority:** Should · **Points:** 5 · **Source:** §8.3 ("네트워크 지연 및 손실 테스트")

**User Story**
As a developer/maintainer, I want a performance test that injects network latency and packet loss, so that streaming resilience under degraded network conditions is measured.

**Acceptance Criteria**
- Given a simulated degraded network (added latency/loss), when the client streams from the server, then behavior (reconnect attempts, error surfacing per CS-20, or graceful quality degradation) is observed and recorded against expectations.

#### CS-33: Performance test — CPU/memory usage & stream quality
**Priority:** Should · **Points:** 5 · **Source:** §8.3 ("CPU/메모리 사용률 모니터링", "스트림 품질 평가")

**User Story**
As a developer/maintainer, I want CPU/memory usage and stream-quality metrics collected during load tests, so that resource consumption and quality trade-offs are visible before release.

**Acceptance Criteria**
- Given a sustained streaming session under load, when CPU/memory are monitored, then usage figures are recorded and compared against the §5.2 hardware baseline (2 core / 2GB RAM).
- Given the same session, when stream quality is evaluated, then a quality assessment (e.g., dropped-frame rate, decode errors) is recorded.

#### CS-34: 60%+ code coverage gate in CTest/CI
**Priority:** Must · **Points:** 3 · **Source:** §8.1 ("60% 이상 코드 커버리지 목표"), §12; instruction.md §7

**User Story**
As a developer/maintainer, I want code coverage measured and enforced at 60%+ as part of automated test runs, so that the Definition of Done coverage bar (§12) is objectively verifiable.

**Acceptance Criteria**
- Given the `tests` target is run via CTest, when coverage is measured, then a coverage report is produced and the build flags a failure if aggregate coverage falls below 60%.

---

### Epic: Security

#### CS-35: Evaluate RTSPS (RTSP over TLS) feasibility
**Priority:** Could · **Points:** 3 · **Source:** §9.1 ("RTSPS 지원 검토")

**User Story**
As a system administrator, I want an evaluation of RTSPS (RTSP over TLS) feasibility for this system, so that the team can decide whether/when to implement encrypted streaming transport.

**Acceptance Criteria**
- Given the current RTSP/Live555/ffmpeg stack choice, when the evaluation is completed, then a written recommendation (feasible now / needs library X / defer) is produced and attached to the architecture documentation (CS-44).
- *(This item is explicitly a "review/evaluate" requirement, not an implementation commitment — see Needs Clarification.)*

#### CS-36: Client authentication mechanism
**Priority:** Should · **Points:** 8 · **Source:** §9.1 ("클라이언트 인증 메커니즘"), §2.2.1 ("사용자 인증 정보 옵션")

**User Story**
As a system administrator, I want clients to authenticate before receiving a stream, so that unauthorized viewers cannot access camera feeds.

**Acceptance Criteria**
- Given a client omits or supplies invalid credentials, when it attempts to connect, then the server rejects the connection (surfaced to the user via CS-20's permission-denied message).
- Given a client supplies valid credentials, when it connects, then the server admits the session as normal.
- *(The concrete authentication mechanism — username/password, token, certificate — is not specified in the source documents; see Needs Clarification. This story is written against the generic contract only.)*

#### CS-37: Encrypted control command transmission
**Priority:** Should · **Points:** 5 · **Source:** §9.1 ("암호화된 제어 명령 전송")

**User Story**
As a system administrator, I want control commands (Connect/Disconnect/FPS/Resolution) transmitted over an encrypted channel, so that they cannot be tampered with or observed in transit.

**Acceptance Criteria**
- Given a control command is sent from client to server, when transmitted, then it travels over an encrypted channel rather than plaintext.
- *(Encryption mechanism/protocol is unspecified in the source documents — see Needs Clarification. instruction.md §6 requires the current plaintext interface to be abstracted so it can be swapped for TLS later; this story delivers that swap.)*

#### CS-38: Input validation (buffer overflow prevention)
**Priority:** Must · **Points:** 5 · **Source:** §9.2 ("입력 검증"); instruction.md §6

**User Story**
As a developer/maintainer, I want all network- and user-facing input points validated, so that malformed input cannot cause buffer overflows or crashes.

**Acceptance Criteria**
- Given server address, port, RTSP responses, and control-command payloads, when input is received, then each is length/range-checked using `std::string`/`std::vector` (no fixed-size C buffers, no `strcpy`/`sprintf`/`gets`) per instruction.md §6.
- Given oversized or malformed input at any of these points, when submitted, then the component rejects it safely (logged via CS-23/CS-20) rather than crashing.

#### CS-39: Memory safety verification (Valgrind/ASan)
**Priority:** Must · **Points:** 3 · **Source:** §9.2 ("메모리 안전성 검사"), §4.7; instruction.md §8

**User Story**
As a developer/maintainer, I want memory-management code checked with Valgrind or AddressSanitizer, so that leaks and memory-safety bugs are caught before release.

**Acceptance Criteria**
- Given a build with new memory-management code, when run under Valgrind or ASan, then no leaks or memory-safety errors are reported.
- Given this check, when a PR touches memory-management code, then the check is part of the PR checklist (instruction.md §8) or wired into CI.

#### CS-40: Access control & permission management
**Priority:** Could · **Points:** 5 · **Source:** §9.2 ("접근 제어 및 권한 관리")

**User Story**
As a system administrator, I want access to system functions governed by defined permissions, so that only authorized users can perform sensitive operations.

**Acceptance Criteria**
- Given an authenticated session (CS-36), when it attempts an operation, then the operation is permitted or denied according to the session's assigned permission level.
- *(No role/permission model is defined in the source documents beyond the generic "end user"/"system administrator" personas — see Needs Clarification.)*

---

### Epic: Deployment / Docker

#### CS-41: Dockerfile for server/client
**Priority:** Must · **Points:** 5 · **Source:** §4.6

**User Story**
As a system administrator, I want a Dockerfile that builds and runs the server/client, so that the system can be deployed in a container without manual environment setup.

**Acceptance Criteria**
- Given the Dockerfile at repo root, when `docker build` runs, then it uses an Ubuntu 20.04 base image, installs required libraries, and builds the project via the documented build script.
- Given the built image, when a container starts, then it launches the server (or client, per build arg/entrypoint selection) as specified in §4.6.

#### CS-42: Standalone client binary packaging
**Priority:** Should · **Points:** 2 · **Source:** §5.1 ("독립 실행 바이너리")

**User Story**
As a system administrator, I want a standalone client binary (no container required), so that the client can be deployed directly on an Ubuntu 20.04 host.

**Acceptance Criteria**
- Given a CMake build/install step, when run on Ubuntu 20.04, then it produces a runnable client binary with its runtime dependencies documented (CS-48).

#### CS-43: Standalone server binary packaging
**Priority:** Should · **Points:** 2 · **Source:** §5.2

**User Story**
As a system administrator, I want a standalone server binary and its hardware/network requirements documented, so that I can deploy the server directly on qualifying hardware.

**Acceptance Criteria**
- Given a CMake build/install step, when run on Ubuntu 20.04, then it produces a runnable server binary.
- Given the installation documentation (CS-48), when it describes server deployment, then it states the minimum hardware (2 core CPU, 2GB RAM, Gigabit Ethernet recommended) from §5.2.

---

### Epic: Documentation

#### CS-44: Architecture diagram documentation
**Priority:** Should · **Points:** 2 · **Source:** §10.1 ("시스템 아키텍처 다이어그램")

**User Story**
As a developer/maintainer, I want `docs/architecture.md` describing the client-server/RTSP architecture, so that new contributors understand system structure quickly.

**Acceptance Criteria**
- Given the system architecture (client/server/RTSP/H.264, per §1.2), when `docs/architecture.md` is authored, then it includes a diagram and description consistent with the actual `src/` layout (CS-1).

#### CS-45: API documentation via Doxygen
**Priority:** Should · **Points:** 3 · **Source:** §10.1 ("API 문서 Doxygen")

**User Story**
As a developer/maintainer, I want public classes/methods documented with Doxygen comments, so that API documentation can be generated automatically.

**Acceptance Criteria**
- Given public classes/methods across `src/`, when annotated per instruction.md §9 (`@brief`, `@param`, `@return`), then Doxygen generates a browsable API reference without warnings for undocumented public symbols.

#### CS-46: CMake build guide
**Priority:** Should · **Points:** 2 · **Source:** §10.1 ("CMake 빌드 가이드")

**User Story**
As a developer, I want a written CMake build guide, so that I can build the project without guessing flags or target names.

**Acceptance Criteria**
- Given the build guide, when a new developer follows it verbatim, then they successfully build client, server, and tests targets.

#### CS-47: vcpkg dependency setup documentation
**Priority:** Should · **Points:** 2 · **Source:** §10.1 ("vcpkg 의존성 설정 문서")

**User Story**
As a developer, I want documentation for setting up vcpkg and installing this project's dependencies, so that environment setup is repeatable.

**Acceptance Criteria**
- Given the documentation, when a new developer follows it, then vcpkg is installed and `vcpkg.json` (CS-2) dependencies resolve successfully.

#### CS-48: Installation guide
**Priority:** Must · **Points:** 2 · **Source:** §10.2 ("설치 가이드")

**User Story**
As a system administrator, I want an installation guide covering both standalone and Docker deployment, so that I can get the system running without reading source code.

**Acceptance Criteria**
- Given the installation guide, when followed on Ubuntu 20.04, then it covers both the standalone binary path (CS-42/CS-43) and the Docker path (CS-41), including hardware/network prerequisites from §5.2/§5.3.

#### CS-49: Usage guide / user manual
**Priority:** Should · **Points:** 3 · **Source:** §10.2 ("사용 설명서")

**User Story**
As an end user, I want a usage guide describing Connect/Disconnect, FPS/Resolution control, and status indicators, so that I can operate the client without trial and error.

**Acceptance Criteria**
- Given the usage guide, when followed, then it walks through the UI elements from §2.2.1 (Connect/Disconnect buttons, FPS/Resolution controls, status bar) and matches the shipped UI.

#### CS-50: Troubleshooting guide
**Priority:** Should · **Points:** 2 · **Source:** §10.2 ("트러블슈팅 가이드")

**User Story**
As an end user or administrator, I want a troubleshooting guide covering the error conditions in §2.1.4, so that I can self-diagnose common failures.

**Acceptance Criteria**
- Given the troubleshooting guide, when a documented error message (from CS-20) appears, then the guide provides a corresponding likely cause and remedy.

#### CS-51: Docker execution guide
**Priority:** Should · **Points:** 2 · **Source:** §10.2 ("Docker 실행 가이드")

**User Story**
As a system administrator, I want a guide specifically for running the system via Docker, so that container-based operation is documented separately from source builds.

**Acceptance Criteria**
- Given the Docker guide, when followed, then it covers building the image (CS-41), required run flags/ports, and how to select server vs. client at container start.

#### CS-52: Code style guide documentation
**Priority:** Could · **Points:** 1 · **Source:** §10.3 ("코드 스타일 가이드")

**User Story**
As a developer/maintainer, I want the naming/layering/template conventions already defined in `instruction.md` published as a discoverable style guide, so that contributors have one canonical reference.

**Acceptance Criteria**
- Given `instruction.md` §§1–4, when a style-guide doc is produced (or `instruction.md` is linked from `docs/`), then it is discoverable from the top-level README/docs index.

#### CS-53: Development environment setup guide
**Priority:** Should · **Points:** 2 · **Source:** §10.3 ("개발 환경 설정 가이드"), §4

**User Story**
As a developer, I want a development-environment setup guide, so that I can get a working toolchain (Ubuntu/WSL2, g++, CMake, vcpkg, VS Code) running quickly.

**Acceptance Criteria**
- Given the setup guide, when followed on Ubuntu 20.04 or WSL2, then it results in a working build per §4.2–§4.5, cross-referencing the existing `setup-dev-environment.sh` scripts where applicable.

#### CS-54: CONTRIBUTING.md
**Priority:** Could · **Points:** 1 · **Source:** §10.3 ("기여 가이드라인")

**User Story**
As a developer/maintainer, I want a `CONTRIBUTING.md`, so that contributors know the commit/branch/PR rules before opening a pull request.

**Acceptance Criteria**
- Given `CONTRIBUTING.md`, when a contributor reads it, then it states the commit message format, branch naming, and PR checklist already defined in instruction.md §8/§12.

---

## 4. Proposed Sprint Mapping (first-pass, to confirm in Sprint Planning)

The requirements document's 5 phases (§7) already assume 2-week increments, which lines up with this framework's default 2-week sprint length. This mapping is a **starting proposal only** — the team should re-confirm scope, capacity, and dates during Sprint Planning; no calendar dates are committed here.

| Sprint | Phase (per §7) | Stories | Points |
|--------|-----------------|---------|--------|
| Sprint 1 | Phase 1 — Foundation | CS-1, CS-2, CS-3, CS-4 | 11 |
| Sprint 2 | Phase 2 — Client | CS-5, CS-6, CS-7, CS-8, CS-12, CS-13, CS-20 | 33 |
| Sprint 3 | Phase 3 — Server | CS-9, CS-10, CS-11, CS-14, CS-15, CS-18, CS-21, CS-22, CS-23 | 45 |
| Sprint 4 | Phase 4 — Advanced Features | CS-16, CS-17, CS-19, CS-35, CS-36, CS-37, CS-38, CS-39, CS-40 | 38 |
| Sprint 5 | Phase 5 — Test & Release | CS-24…CS-34, CS-41, CS-42, CS-43, CS-44…CS-54 | 74 |

Notes on the mapping:
- Sprint 2/3 split follows §7 literally: Phase 2 is "client development" (connect/disconnect, RTSP receive/display, basic UI, error handling), Phase 3 is "server development" (RTSP server, **control command reception/processing**, multi-client, logging). Note that CS-18 (server-side command processing) is scheduled in Sprint 3 because Phase 3's milestone list explicitly includes "제어 명령 수신 및 처리," while the *client-side* FPS/Resolution controls (CS-16, CS-17, CS-19) wait for Sprint 4, whose milestone list is "Frame Rate 제어, Resolution 제어" — i.e., Phase 3 builds the server's generic command handling, Phase 4 completes the end-user-facing feature.
- Sprint point loads are uneven (11 / 33 / 45 / 38 / 74) and Sprint 5 in particular is far too large for one 2-week increment for a typical small team. This mirrors the source document's own phase structure rather than a real capacity plan; flagging it explicitly so the team rebalances into a realistic number of sprints during Sprint Planning rather than treating "5 phases = 5 sprints" as fixed.
- Sprint 5 bundles all of Testing, Deployment, and Documentation because §7's Phase 5 milestone list literally does the same ("단위 테스트, 통합 테스트, Docker 이미지, 문서화"); in practice this is likely 2–3 real sprints and should be split by the team.

---

## 5. Needs Clarification

Items below are referenced in the source documents but not specified precisely enough to lock down a final testable acceptance criterion. Stories were still written against the generic/observable contract; the specifics below should be resolved during backlog refinement before implementation starts on the affected story.

1. **Exact FPS options (CS-16, CS-18, CS-26)** — §2.1.3 gives "예: 15 FPS, 30 FPS, 60 FPS," explicitly marked as an example ("예"), not a final list. Need the confirmed selectable set.
2. **Exact resolution options (CS-17, CS-18, CS-26)** — §2.1.3 gives "예: 480p, 720p, 1080p," also marked as an example. Need confirmed pixel dimensions and final list.
3. **Authentication mechanism (CS-7, CS-36)** — §2.2.1 and §9.1 both call for user/client authentication but neither specifies the mechanism (username/password, token, client certificate, API key). Blocks final design of the auth input field and the server-side check.
4. **RTSPS scope (CS-35)** — §9.1 says "지원 검토" (review/evaluate support), not "implement." Unclear whether the Phase 4 deliverable is a feasibility spike (as modeled here) or a full TLS-transport implementation. 
5. **Encrypted control-command transport (CS-37)** — §9.1 requires encrypted control commands but does not specify the protocol/mechanism (e.g., wrap the whole control channel in TLS vs. payload-level encryption). instruction.md §6 only says to keep the interface swappable.
6. **Access control / permission model (CS-40)** — §9.2 calls for "접근 제어 및 권한 관리" without defining roles or permission levels beyond the generic "end user" / "system administrator" personas used elsewhere in the documents.
7. **RTSP transport library choice (CS-12, CS-14, CS-15)** — §4.5/§6 list "Live555 **또는** ffmpeg" as alternatives without deciding between them. This is an architecture decision that should be made before implementation starts on the Streaming/RTSP epic, not a backlog gap per se, but it affects estimates for CS-12/14/15.
8. **Custom RTSP port configuration (CS-7)** — §5.3 allows "554 또는 사용자 정의 포트" but the source docs don't say how a custom port is configured end-to-end (client UI field exists per CS-7; server-side configuration mechanism is unspecified).
