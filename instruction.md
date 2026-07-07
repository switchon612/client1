# Instruction — 프로젝트 전역 규칙 및 원칙

이 문서는 `camera_surveillance_requirements.md`를 기반으로, 카메라 관제 시스템(Camera Surveillance System) 전체 코드베이스에 적용되는 규칙·원칙·템플릿을 정의합니다. 사람 개발자와 AI 어시스턴트(GitHub Copilot, Codex, Claude) 모두 이 문서를 기준으로 작업합니다.

---

## 1. 아키텍처 원칙

### 1.1 계층 분리
- **common**: client/server가 공유하는 코드만 위치 (로깅, 네트워크 유틸, 데이터 구조체). client/server 어느 쪽에도 종속되지 않아야 함.
- **client**: UI(Qt) 계층과 RTSP 수신 계층을 분리. UI 코드(`src/client/ui/`)는 RTSP/네트워크 코드(`src/client/rtsp/`)를 직접 몰라야 하며, 시그널/슬롯 또는 콜백 인터페이스로만 통신.
- **server**: RTSP 스트리밍 계층(`src/server/rtsp/`)과 카메라 제어 계층(`src/server/camera/`)을 분리. 하나의 클래스가 두 책임을 동시에 갖지 않는다.
- 순환 의존성 금지: `client`와 `server`는 서로를 include하지 않는다. 공유가 필요하면 `common`으로 옮긴다.

### 1.2 스레딩 원칙 (요구사항 2.2.2 대응)
- 비디오 수신/디코딩은 반드시 워커 스레드에서 수행하고, UI 스레드(Qt main thread)를 블로킹하지 않는다.
- 제어 명령(Connect/Disconnect/FPS/Resolution 변경)에 대한 UI 반응 시간은 500ms 미만을 목표로 한다. 네트워크 I/O가 필요한 명령은 비동기로 처리하고 즉시 UI 피드백(로딩 상태 등)을 준다.
- 스레드 간 데이터 전달은 Qt의 signal/slot(Qt::QueuedConnection) 또는 스레드 안전 큐를 사용하고, 원시 뮤텍스 공유 상태를 최소화한다.

---

## 2. 디렉토리 구조 규칙

요구사항 문서 11장의 구조를 표준으로 따른다:

```
camera-surveillance/
├── CMakeLists.txt
├── vcpkg.json
├── Dockerfile
├── instruction.md
├── src/
│   ├── common/
│   ├── client/
│   │   ├── ui/
│   │   └── rtsp/
│   └── server/
│       ├── rtsp/
│       └── camera/
├── tests/
├── docs/
└── README.md
```

- 새 모듈은 위 구조 중 하나에 속해야 한다. 어디에도 속하지 않는 최상위 소스 디렉토리를 임의로 만들지 않는다.
- 헤더(`.h`)와 구현(`.cpp`)은 같은 디렉토리에 짝으로 둔다.
- Qt UI 폼(`.ui`)은 대응하는 `.h`/`.cpp`와 같은 디렉토리(`src/client/ui/`)에 둔다.

---

## 3. 네이밍 컨벤션

| 대상 | 규칙 | 예시 |
|------|------|------|
| 클래스/구조체 | PascalCase | `RtspClient`, `CameraController` |
| 함수/메서드 | camelCase | `connectToServer()`, `setFrameRate()` |
| 멤버 변수 | camelCase + `m_` 접두사 | `m_frameRate`, `m_isConnected` |
| 지역 변수/파라미터 | camelCase | `frameCount`, `serverAddress` |
| 상수/enum 값 | UPPER_SNAKE_CASE | `MAX_CLIENTS`, `DEFAULT_RTSP_PORT` |
| 파일명 | snake_case | `rtsp_client.h`, `main_window.cpp` |
| 네임스페이스 | 소문자 단어 | `namespace camsurv { ... }` |
| 테스트 파일 | `test_<대상>.cpp` | `test_rtsp_client.cpp` |

모든 소스는 최상위 네임스페이스 `camsurv`로 감싼다 (`camsurv::client`, `camsurv::server`, `camsurv::common` 하위 네임스페이스 사용 가능).

---

## 4. 파일 템플릿

### 4.1 헤더 파일 템플릿
```cpp
#pragma once

#include <string>

namespace camsurv {

class ClassName {
 public:
  ClassName();
  ~ClassName();

  // 공개 API는 동사형으로 의도를 명확히 한다.
  bool doSomething(const std::string& param);

 private:
  // m_ 접두사 + camelCase
  int m_state = 0;
};

}  // namespace camsurv
```

- `#ifndef` 가드 대신 `#pragma once`를 사용한다 (프로젝트 전체 컴파일러가 GCC/Clang으로 고정되어 있어 지원 문제 없음).
- 표준 라이브러리 include를 먼저, 서드파티(Qt/OpenCV) include를 다음, 프로젝트 내부 include를 마지막에 배치한다.

### 4.2 소스 파일 템플릿
```cpp
#include "class_name.h"

#include "common/logging.h"

namespace camsurv {

ClassName::ClassName() {
  LOG_INFO("ClassName created");
}

ClassName::~ClassName() = default;

bool ClassName::doSomething(const std::string& param) {
  if (param.empty()) {
    LOG_ERROR("doSomething called with empty param");
    return false;
  }
  // ...
  return true;
}

}  // namespace camsurv
```

### 4.3 CMakeLists.txt (하위 모듈) 템플릿
```cmake
add_library(camsurv_common
    logging.cpp
    network.cpp
)
target_include_directories(camsurv_common PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_compile_features(camsurv_common PUBLIC cxx_std_17)
```

- 각 타겟(`client`, `server`, `tests`)은 `add_subdirectory()` 체인으로 구성한다. 최상위 `CMakeLists.txt`가 직접 모든 타겟을 나열할 필요는 없다 — `add_subdirectory(src)` 후 `src/CMakeLists.txt`가 다시 `common`/`client`/`server`를 `add_subdirectory()`하는 것처럼 중첩해도 무방하다. 핵심은 각 타겟이 `add_subdirectory()`를 통해서만 추가되고, 최상위 파일에 타겟 정의가 직접 나열되지 않는 것이다.
- 컴파일 옵션(경고 레벨 등)은 최상위에서 `add_compile_options(-Wall -Wextra)`로 전역 설정하고, 개별 타겟에서 재정의하지 않는다.

### 4.4 Google Test 템플릿
```cpp
#include <gtest/gtest.h>

#include "rtsp/rtsp_client.h"

namespace camsurv {
namespace {

TEST(RtspClientTest, ConnectFailsOnInvalidAddress) {
  RtspClient client;
  EXPECT_FALSE(client.connect("", 0));
}

}  // namespace
}  // namespace camsurv
```

---

## 5. 에러 처리 및 로깅 원칙

- **예외는 프로그래밍 오류(계약 위반)에만 사용**하고, 네트워크 오류/타임아웃 등 예상 가능한 실패는 반환값(`bool`/`std::optional`/에러 코드 enum)으로 표현한다. RTSP/네트워크 계층에서 예외를 던지지 않는다.
- 모든 에러는 사용자에게 노출되기 전에 반드시 로깅한다 (요구사항 2.1.4).
- 로깅은 `common/logging.h`의 공용 매크로(`LOG_INFO`, `LOG_WARN`, `LOG_ERROR`)만 사용하고, `std::cout`/`printf`를 직접 호출하지 않는다.
- 로그 메시지에는 컨텍스트(어떤 클라이언트/세션인지)를 포함한다. 예: `LOG_ERROR("[session=" + sessionId + "] connection timeout")`.
- 사용자에게 보여지는 에러 메시지(UI)와 내부 로그 메시지는 분리한다 — UI 메시지는 사용자 친화적으로, 로그는 디버깅 가능하도록 상세하게 작성한다.

---

## 6. 보안 원칙 (요구사항 9장 대응)

- 네트워크/사용자 입력을 받는 모든 지점(서버 주소, 포트, RTSP 응답, 제어 명령 파싱)에서 입력 검증을 수행한다. 길이 제한, 범위 체크 없이 고정 크기 버퍼에 복사하지 않는다.
- 고정 크기 C 스타일 버퍼(`char buf[N]`) 대신 `std::string`/`std::vector`를 사용한다. `strcpy`, `sprintf`, `gets` 등 안전하지 않은 C 함수 사용 금지.
- 포인터 소유권은 스마트 포인터(`std::unique_ptr`, `std::shared_ptr`)로 명시한다. `new`/`delete` 직접 사용 금지 (라이브러리 C API와의 경계는 예외로 허용하되 즉시 스마트 포인터로 래핑). **예외**: Qt의 부모-자식 소유권 모델을 따르는 `QObject` 파생 위젯(예: `new QLabel(parentWidget)`)은 부모가 소멸 시 자식을 자동 삭제하므로 raw `new`를 그대로 사용한다 — 이 경우 스마트 포인터로 감싸면 Qt의 자체 삭제와 이중 해제(double-free) 충돌을 일으키므로 오히려 금지된다.
- 인증/암호화(RTSPS, 클라이언트 인증)가 요구사항에 추가되기 전까지는 평문 RTSP를 사용하되, 해당 코드는 나중에 TLS로 교체 가능하도록 인터페이스를 추상화해 둔다.

---

## 7. 테스트 원칙 (요구사항 8장 대응)

- 코드 커버리지 목표: **60% 이상**. 새 기능 추가 시 대응하는 `tests/test_*.cpp`를 함께 작성한다.
- 우선순위 테스트 대상: RTSP 클라이언트/서버 통신, 프레임 처리 로직, 설정(FPS/Resolution) 변경 로직.
- 네트워크 I/O가 필요한 로직은 인터페이스로 추상화하여 단위 테스트에서는 mock/fake로 대체하고, 실제 네트워크를 여는 테스트는 통합 테스트로 별도 분리한다.
- 테스트는 `CTest`(`add_test`) 또는 `tests` 타겟 실행 파일로 CI에서 자동 실행 가능해야 한다.

---

## 8. Git / 커밋 / PR 규칙

- 커밋 메시지는 `<영역>: <요약>` 형식을 따른다. 영역 예: `client`, `server`, `common`, `build`, `docs`, `test`.
  - 예: `client: RTSP 재연결 시 타임아웃 처리 추가`
- 기능 단위로 커밋을 쪼갠다 (한 커밋 = 한 논리적 변경).
- PR은 다음을 포함해야 병합 가능하다:
  - 관련 테스트 추가/통과
  - `docs/` 갱신 필요 시 함께 반영
  - Valgrind 또는 AddressSanitizer로 메모리 누수 확인 (신규 메모리 관리 코드가 있는 경우)
- `main` 브랜치에 직접 커밋하지 않고 기능 브랜치(`feature/<설명>`, `fix/<설명>`)를 사용한다.

---

## 9. 문서화 규칙 (요구사항 10장 대응)

- 공개 클래스/메서드에는 Doxygen 스타일 주석(`/** ... */`, `@brief`, `@param`, `@return`)을 작성한다. 구현 세부사항이 아닌 "왜/무엇을 보장하는지"를 적는다.
- WHAT을 설명하는 인라인 주석은 지양한다 — 코드 자체로 읽히지 않는 경우(비직관적 제약, 특정 버그 회피, 숨은 불변조건)에만 짧은 주석을 남긴다.
- 새 모듈 추가 시 `docs/architecture.md`에 다이어그램/설명을 갱신한다.
- `README.md`는 항상 최신 빌드/실행 방법을 반영한다 (`setup-dev-environment.sh` / `setup-dev-environment-macos.sh` 참조).

---

## 10. 빌드/환경 규칙

- C++ 표준은 **C++17**을 기본으로 하며, C++20 기능은 컴파일러 최소 버전(g++ 9.0+, Apple clang)에서 지원되는 경우에만 사용한다.
- 플랫폼 분기가 필요한 코드(예: macOS Homebrew 경로 vs Linux apt 경로)는 `CMakeLists.txt`의 `if(APPLE)` / `if(UNIX AND NOT APPLE)`로 처리하고, 소스 코드에는 `#ifdef __APPLE__` 사용을 최소화한다.
- 의존성은 가능하면 `vcpkg.json`(manifest 모드)으로 선언한다. Homebrew/apt로만 존재하는 라이브러리(예: macOS의 live555 부재)는 `docs/installation.md`에 플랫폼별 대안을 명시한다.

---

## 11. AI 어시스턴트 작업 가이드

이 프로젝트는 GitHub Copilot / Codex / Claude를 사용한 개발을 전제로 한다. AI에게 작업을 맡길 때:

- 이 `instruction.md`의 네이밍/디렉토리/템플릿 규칙을 우선 적용한다.
- 요구사항에 없는 기능(불필요한 추상화, 미사용 설정 옵션 등)을 추가하지 않는다.
- 네트워크/스트리밍 관련 코드를 생성할 때는 반드시 에러 처리(§5)와 입력 검증(§6)을 포함한다.
- 새 파일 생성 시 §4의 템플릿을 그대로 따른다.

---

## 12. Definition of Done 체크리스트 (요구사항 12장)

새 기능/PR이 완료되었다고 간주하려면:

- [ ] 요구사항에 명시된 기능 동작 확인
- [ ] 관련 단위 테스트 작성 및 통과
- [ ] 코드 커버리지 60% 이상 유지
- [ ] 로깅/에러 처리 원칙(§5) 준수
- [ ] 보안 원칙(§6) 준수 (입력 검증, 스마트 포인터)
- [ ] 문서(§9) 갱신
- [ ] 코드 리뷰 승인

---

**작성 기준 문서**: `camera_surveillance_requirements.md` (버전 1.0, 2026-07-07)
**최종 수정일**: 2026-07-07
