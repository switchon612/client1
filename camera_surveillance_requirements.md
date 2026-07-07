# 카메라 관제 시스템 요구사항 문서 V0.1

## 1. 개요

### 1.1 시스템 개요
카메라 관제 시스템(Camera Surveillance System)은 클라이언트-서버 구조의 실시간 비디오 스트리밍 및 제어 시스템입니다. 클라이언트는 서버에 접속하여 원격 카메라로부터 비디오 스트림을 수신하고, 화면 제어 명령을 전송할 수 있습니다.

### 1.2 시스템 아키텍처
```
┌─────────────┐          RTSP/H.264          ┌─────────────┐
│   Client    │ ◄────────────────────────── │   Server    │
│  (C++/Qt)   │ ───────────────────────────► │  (Camera)   │
└─────────────┘      제어 명령 (Connect)     └─────────────┘
```

---

## 2. 클라이언트(Client) 요구사항

### 2.1 주요 기능

#### 2.1.1 서버 접속/해제 제어
- **접속(Connect)**
  - 사용자가 서버에 접속 가능
  - 서버 주소(IP/호스트명) 및 포트 입력 필요
  - 접속 성공/실패 상태 표시
  
- **접속 해제(Disconnect)**
  - 활성 연결 종료 기능
  - 정상 해제 및 강제 종료 지원

#### 2.1.2 비디오 스트리밍 재생
- RTSP 프로토콜을 통한 서버의 H.264 인코딩 비디오 수신
- 실시간 비디오 화면 표시
- OpenCV를 이용한 비디오 프레임 처리

#### 2.1.3 화면 제어
- **Frame Rate (FPS) 제어**
  - 프레임 레이트 조정 가능 (예: 15 FPS, 30 FPS, 60 FPS)
  - 네트워크 대역폭 최적화
  
- **Resolution 제어**
  - 해상도 변경 (예: 480p, 720p, 1080p)
  - 디스플레이 성능에 따른 최적화

#### 2.1.4 에러 처리 및 사용자 피드백
- **에러 메시지 표출**
  - 네트워크 연결 실패
  - 서버 응답 타임아웃
  - 잘못된 스트림 포맷
  - 권한 없음 등의 에러
- **상태 표시**
  - 연결 상태 (연결됨/연결 안 됨)
  - 송수신 데이터량
  - 현재 FPS/해상도 표시

### 2.2 UI/UX 요구사항

#### 2.2.1 사용자 인터페이스
- **Main Window**
  - 비디오 재생 영역 (중앙)
  - 제어 패널 (하단)
  - 상태 표시줄 (하단)

- **제어 버튼**
  - Connect 버튼
  - Disconnect 버튼
  - FPS 조절 슬라이더/콤보박스
  - Resolution 선택 콤보박스

- **입력 필드**
  - 서버 주소 입력 (텍스트박스)
  - 포트 번호 입력 (스핀박스)
  - 사용자 인증 정보 (옵션)

#### 2.2.2 반응성
- 제어 명령 응답 시간 < 500ms
- UI 블로킹 없이 백그라운드 스트리밍 진행

---

## 3. 서버 요구사항

### 3.1 주요 기능

#### 3.1.1 클라이언트 연결 관리
- 다중 클라이언트 접속 처리
- 접속 요청 수락/거절
- 연결 상태 모니터링

#### 3.1.2 RTSP 비디오 스트리밍
- RTSP 서버 구현 또는 통합
- H.264 비디오 인코딩
- 설정된 Frame Rate/Resolution에 따른 스트림 제공

#### 3.1.3 원격 제어 명령 처리
- 클라이언트로부터 FPS/Resolution 변경 명령 수신
- 해당 설정을 적용하여 스트림 조정
- 명령 수행 결과 응답

#### 3.1.4 로깅 및 모니터링
- 클라이언트 접속 로그
- 스트림 전송 상태 로그
- 에러 발생 로그

---

## 4. 개발 환경(Development Environment)

### 4.1 운영 체제
- **Primary**: Ubuntu (20.04 LTS 또는 이상)
- **Alternative**: WSL2 (Windows Subsystem for Linux 2)

### 4.2 개발 도구 및 IDE
- **IDE**: VS Code
- **AI Assistant**: GitHub Copilot, Codex, Claude
- **Text Editor Support**: Syntax highlighting, IntelliSense

### 4.3 프로그래밍 언어 및 컴파일러
- **Language**: C++17/C++20
- **Compiler**: g++ (GCC 9.0 이상)
- **Standard**: ISO C++17

### 4.4 빌드 도구
- **Build System**: CMake 3.10 이상
- **Build Command**: 
  ```bash
  mkdir build
  cd build
  cmake ..
  make
  ```

### 4.5 의존성 관리
- **Package Manager**: vcpkg
- **Required Libraries**:
  - Qt5/Qt6 (UI 프레임워크)
  - OpenCV (비디오 처리)
  - Live555 또는 ffmpeg (RTSP/H.264 처리)
  - Google Test (단위 테스트)

### 4.6 배포
- **Container**: Docker
- **Dockerfile**: 자체 작성 필요
  - 기본 이미지: Ubuntu 20.04
  - 필요 라이브러리 설치
  - 빌드 스크립트 포함
  - 컨테이너 실행 시 서버/클라이언트 실행

### 4.7 디버깅 도구
- **Debugger**: GDB (GNU Debugger)
- **Profiling**: Valgrind (메모리 누수 검사)
- **Logging**: 사용자 정의 로깅 시스템

---

## 5. 실행 환경(Runtime Environment)

### 5.1 클라이언트 실행 환경
- **OS**: Ubuntu (20.04 LTS 또는 이상)
- **Deployment**:
  - Option 1: 독립 실행 바이너리
  - Option 2: Docker 컨테이너
  
### 5.2 서버 실행 환경
- **OS**: Ubuntu (20.04 LTS 또는 이상)
- **Hardware Requirements**:
  - CPU: 2 Core 이상
  - RAM: 2GB 이상
  - Network: Gigabit Ethernet (권장)
- **Deployment**:
  - Option 1: 독립 실행 바이너리
  - Option 2: Docker 컨테이너

### 5.3 네트워크 요구사항
- **Protocol**: RTSP (Real Time Streaming Protocol)
- **Codec**: H.264 (AVC)
- **Port**: 554 (RTSP 기본 포트) 또는 사용자 정의 포트
- **Bandwidth**: 최소 5 Mbps (1080p/30fps 기준)

---

## 6. 기술 스택 명세

| 항목 | 선택지 | 비고 |
|------|--------|------|
| **Language** | C++17/C++20 | 성능 최적화 |
| **UI Framework** | Qt5/Qt6 | 크로스플랫폼 지원 |
| **Vision Library** | OpenCV 4.x | 비디오 처리 및 분석 |
| **Streaming** | Live555/ffmpeg | RTSP/H.264 처리 |
| **Build Tool** | CMake 3.10+ | 자동화 빌드 |
| **Package Manager** | vcpkg | 의존성 관리 |
| **Compiler** | g++ 9.0+ | GNU C++ 컴파일러 |
| **Debugger** | GDB | 디버깅 도구 |
| **Testing** | Google Test | 단위/통합 테스트 |
| **Container** | Docker | 배포 자동화 |
| **Version Control** | Git | 소스 코드 관리 |

---

## 7. 개발 단계별 마일스톤

### Phase 1: 기본 구조 설립 (Week 1-2)
- [ ] CMake 프로젝트 구조 설정
- [ ] vcpkg 의존성 관리 구성
- [ ] 기본 Qt UI 작성
- [ ] 로깅 시스템 구현

### Phase 2: 클라이언트 개발 (Week 3-4)
- [ ] 서버 접속/해제 기능 구현
- [ ] RTSP 비디오 스트림 수신 및 표시
- [ ] 기본 UI 제어 로직 구현
- [ ] 에러 처리 및 메시지 표출

### Phase 3: 서버 개발 (Week 5-6)
- [ ] RTSP 서버 구현
- [ ] 제어 명령 수신 및 처리
- [ ] 멀티클라이언트 지원
- [ ] 로깅 및 모니터링

### Phase 4: 고급 기능 (Week 7-8)
- [ ] Frame Rate 제어
- [ ] Resolution 제어
- [ ] 성능 최적화
- [ ] 보안 강화 (인증, 암호화)

### Phase 5: 테스트 및 배포 (Week 9-10)
- [ ] 단위 테스트 작성 (Google Test)
- [ ] 통합 테스트
- [ ] Docker 이미지 작성
- [ ] 문서화 완성

---

## 8. 테스트 전략

### 8.1 단위 테스트
- **Framework**: Google Test (gtest)
- **Coverage**: 60% 이상 코드 커버리지 목표
- **Target Areas**:
  - RTSP 클라이언트/서버 통신
  - 프레임 처리 로직
  - 설정 변경 로직

### 8.2 통합 테스트
- 클라이언트-서버 연결 테스트
- 실시간 비디오 스트림 테스트
- 제어 명령 송수신 테스트
- 에러 시나리오 테스트

### 8.3 성능 테스트
- 동시 클라이언트 연결 (최소 10개)
- 네트워크 지연 및 손실 테스트
- CPU/메모리 사용률 모니터링
- 스트림 품질 평가

---

## 9. 보안 요구사항

### 9.1 통신 보안
- [ ] RTSPS (RTSP over TLS) 지원 검토
- [ ] 클라이언트 인증 메커니즘
- [ ] 암호화된 제어 명령 전송

### 9.2 시스템 보안
- [ ] 입력 검증 (버퍼 오버플로우 방지)
- [ ] 메모리 안전성 검사
- [ ] 접근 제어 및 권한 관리

---

## 10. 문서화 요구사항

### 10.1 기술 문서
- 시스템 아키텍처 다이어그램
- API 문서 (Doxygen)
- CMake 빌드 가이드
- vcpkg 의존성 설정 문서

### 10.2 사용자 문서
- 설치 가이드
- 사용 설명서
- 트러블슈팅 가이드
- Docker 실행 가이드

### 10.3 개발자 문서
- 코드 스타일 가이드
- 개발 환경 설정 가이드
- 기여 가이드라인 (CONTRIBUTING.md)

---

## 11. 예상 프로젝트 구조

```
camera-surveillance/
├── CMakeLists.txt
├── vcpkg.json
├── Dockerfile
├── src/
│   ├── common/
│   │   ├── logging.h
│   │   ├── logging.cpp
│   │   └── network.h
│   ├── client/
│   │   ├── main.cpp
│   │   ├── client.h
│   │   ├── client.cpp
│   │   ├── ui/
│   │   │   ├── main_window.h
│   │   │   ├── main_window.cpp
│   │   │   └── mainwindow.ui
│   │   └── rtsp/
│   │       ├── rtsp_client.h
│   │       └── rtsp_client.cpp
│   └── server/
│       ├── main.cpp
│       ├── server.h
│       ├── server.cpp
│       ├── rtsp/
│       │   ├── rtsp_server.h
│       │   └── rtsp_server.cpp
│       └── camera/
│           ├── camera.h
│           └── camera.cpp
├── tests/
│   ├── CMakeLists.txt
│   ├── test_rtsp_client.cpp
│   ├── test_rtsp_server.cpp
│   └── test_network.cpp
├── docs/
│   ├── architecture.md
│   ├── installation.md
│   ├── usage_guide.md
│   └── api_reference.md
└── README.md
│
│── agents/
│   ├── skills
│   ├── scripts
│   ├── references
└── backlogs
```

---

## 12. 성공 기준(Definition of Done)

- [ ] 모든 필수 기능 구현 완료
- [ ] 코드 커버리지 60% 이상 달성
- [ ] 모든 단위/통합 테스트 통과
- [ ] 문서화 완성
- [ ] Docker 이미지 빌드 성공
- [ ] 성능 요구사항 충족 (FPS, 지연시간)
- [ ] 보안 검토 완료
- [ ] 코드 리뷰 승인

---

**문서 작성일**: 2026-07-07  
**최종 수정일**: 2026-07-07  
**버전**: 1.0
