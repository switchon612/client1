# Setup Manager - 개발 환경 구성 가이드

## 📋 개요

이 문서는 카메라 관제 시스템(Camera Surveillance System)의 **Setup Manager**를 설명합니다. Setup Manager는 요구사항 문서(`camera_surveillance_requirements.md`)에 정의된 모든 개발 도구, 개발 환경, 그리고 VS Code 설정을 자동으로 구성하는 역할을 합니다.

---

## 🛠️ Setup Manager 구성 요소

### 1. **Copilot Setup Steps** (``.github/workflows/copilot-setup-steps.yml``)
- **목적**: GitHub Copilot 클라우드 에이전트의 개발 환경 자동 구성
- **실행 시점**: Copilot이 작업을 시작하기 전에 자동 실행
- **포함 내용**:
  - 시스템 패키지 업데이트
  - 빌드 도구 설치 (CMake, g++, Make)
  - 개발 라이브러리 설치 (Qt5, OpenCV, Live555, FFmpeg)
  - 디버깅 및 프로파일링 도구 설치 (GDB, Valgrind)
  - 테스트 프레임워크 설치 (Google Test)
  - Docker 설치
  - vcpkg 설치
  - 프로젝트 디렉토리 구조 생성

### 2. **Local Setup Script**
- **목적**: 로컬 개발 환경 자동 구성
- **사용 방식**: 터미널에서 스크립트 직접 실행
- **포함 내용**: Copilot Setup Steps과 동일한 구성 + 추가 검증
- OS에 맞는 스크립트를 선택하세요:
  - Ubuntu/Debian: ``setup-dev-environment.sh`` (apt-get 기반)
  - macOS: ``setup-dev-environment-macos.sh`` (Homebrew 기반)

#### 사용 방법 (Ubuntu/Debian):
```bash
# 기본 실행
./setup-dev-environment.sh

# Docker 설치 건너뛰기
./setup-dev-environment.sh --skip-docker

# vcpkg 설치 건너뛰기
./setup-dev-environment.sh --skip-vcpkg

# 도움말 보기
./setup-dev-environment.sh --help
```

#### 사용 방법 (macOS):
```bash
# 기본 실행 (Homebrew가 없으면 자동 설치)
./setup-dev-environment-macos.sh

# Docker Desktop 설치 건너뛰기
./setup-dev-environment-macos.sh --skip-docker

# vcpkg 설치 건너뛰기
./setup-dev-environment-macos.sh --skip-vcpkg

# 도움말 보기
./setup-dev-environment-macos.sh --help
```

> **참고**: macOS에서는 Valgrind를 사용할 수 없습니다(Apple Silicon 미지원). 대신 `leaks`, Xcode Instruments, 또는 `-fsanitize=address,undefined` 컴파일 옵션을 사용하세요. GDB도 macOS에서 프로세스에 attach하려면 별도의 코드 서명이 필요합니다.

### 3. **VS Code 설정** (``.vscode/``)

#### 3.1 Settings (``settings.json`` / ``c_cpp_properties.json``)
- 플랫폼별(Mac/Linux) 컴파일러 경로 및 헤더 포함 경로는 ``c_cpp_properties.json``에서 관리 (VS Code C/C++ 확장이 OS에 맞는 구성을 자동 선택)
- Qt5/OpenCV 라이브러리 경로 설정 (Mac: Homebrew 경로, Linux: apt 경로)
- CMake 설정
- 자동 포맷팅 설정 (clang-format)

#### 3.2 Extensions (``extensions.json``)
추천 VS Code 확장 프로그램:
- **C++ Tools** (ms-vscode.cpptools)
- **C++ Tools Extension Pack** (ms-vscode.cpptools-extension-pack)
- **CMake Tools** (ms-cmake-tools.cmake-tools)
- **CMake** (twxs.cmake)
- **Makefile Tools** (ms-vscode.makefile-tools)
- **GitLens** (eamodio.gitlens)
- **Remote Development Pack** (ms-vscode-remote 시리즈)
- **Clang Format** (xaver.clang-format)
- **Cortex Debug** (marus25.cortex-debug)

#### 3.3 Launch Configurations (``launch.json``)
3가지 디버그 구성:
- **GDB Debug - Client**: 클라이언트 프로그램 디버깅
- **GDB Debug - Server**: 서버 프로그램 디버깅
- **GDB Debug - Tests**: 단위 테스트 디버깅

#### 3.4 Build Tasks (``tasks.json``)
12가지 빌드 및 실행 작업:
- CMake 설정 (Debug/Release)
- 빌드 작업 (Client/Server/Tests/All)
- 정소 작업
- 실행 작업
- 테스트 실행
- 메모리 검사 (Valgrind)

---

## 📋 설치된 도구 및 라이브러리

### 빌드 도구
| 도구 | 버전 | 용도 |
|------|------|------|
| **CMake** | 3.10+ | 빌드 자동화 |
| **g++** | 9.0+ | C++ 컴파일러 |
| **Make** | 4.0+ | 빌드 관리 |
| **git** | 2.0+ | 버전 관리 |

### 개발 라이브러리
| 라이브러리 | 버전 | 용도 |
|----------|------|------|
| **Qt5** | 5.x | UI 프레임워크 |
| **OpenCV** | 4.x | 비디오 처리 |
| **Live555** | Latest | RTSP 스트리밍 |
| **FFmpeg** | Latest | H.264 인코딩/디코딩 |

### 디버깅 및 분석 도구
| 도구 | 용도 |
|------|------|
| **GDB** | 소스 코드 디버깅 |
| **Valgrind** | 메모리 누수 검사 |
| **gdbserver** | 원격 디버깅 |

### 테스트 및 문서화
| 도구 | 용도 |
|------|------|
| **Google Test** | 단위 테스트 프레임워크 |
| **Doxygen** | API 문서 자동 생성 |
| **Graphviz** | 다이어그램 생성 |

### 패키지 관리
| 도구 | 용도 |
|------|------|
| **vcpkg** | C++ 라이브러리 의존성 관리 |
| **Docker** | 컨테이너 기반 배포 |

---

## 🚀 빠른 시작

### Step 1: 저장소 클론
```bash
git clone <repository-url>
cd client1
```

### Step 2: 개발 환경 설정
#### 옵션 A: 자동 설정 스크립트 사용 (권장)
```bash
./setup-dev-environment.sh
```

#### 옵션 B: 수동 설정 (도구별 설치)
각 도구를 개별적으로 설치하려면:
```bash
# CMake 설치
sudo apt-get install cmake

# Qt5 설치
sudo apt-get install qtbase5-dev

# OpenCV 설치
sudo apt-get install libopencv-dev

# 기타 도구 설치...
```

### Step 3: VS Code 열기
```bash
code .
```

VS Code가 열리면:
1. 확장 프로그램 탭에서 추천 확장 설치
2. CMake 설정 자동으로 감지됨
3. IntelliSense 활성화

### Step 4: 빌드 설정
```bash
mkdir build
cd build
cmake ..
make
```

또는 VS Code에서:
- `Ctrl+Shift+B` (또는 `Cmd+Shift+B` on macOS): 빌드 작업 실행

### Step 5: 디버깅
```bash
# 클라이언트 디버깅
./build/client

# 또는 VS Code에서 F5 키 누르기
```

---

## ⚙️ VS Code 주요 기능

### 빌드 작업 실행
- **Ctrl+Shift+B**: 기본 빌드 작업 (Build All Debug)
- **Ctrl+Shift+P** → "Tasks: Run Task" → 원하는 작업 선택

### 디버깅
- **F5**: 디버그 시작
- **Ctrl+Shift+D**: 디버그 탭 열기
- 중단점 설정: 라인 번호 왼쪽 클릭

### 코드 검색 및 이동
- **Ctrl+P**: 파일 빠른 열기
- **Ctrl+G**: 특정 줄로 이동
- **Ctrl+F**: 파일 내 검색
- **Ctrl+Shift+F**: 전체 프로젝트 검색
- **F12**: 정의로 이동
- **Ctrl+K Ctrl+I**: 메서드 정보 표시

### 포맷팅
- **Ctrl+Shift+I**: 전체 파일 포맷
- **Ctrl+K Ctrl+F**: 선택 영역 포맷

---

## 📊 프로젝트 구조

```
client1/
├── .github/
│   └── workflows/
│       └── copilot-setup-steps.yml     # Copilot 환경 설정
├── .vscode/
│   ├── settings.json                    # VS Code 설정
│   ├── extensions.json                  # 추천 확장 프로그램
│   ├── launch.json                      # 디버그 구성
│   └── tasks.json                       # 빌드 작업
├── src/
│   ├── common/                          # 공용 코드
│   ├── client/                          # 클라이언트 코드
│   │   ├── ui/                          # Qt UI 구현
│   │   └── rtsp/                        # RTSP 클라이언트
│   └── server/                          # 서버 코드
│       ├── rtsp/                        # RTSP 서버
│       └── camera/                      # 카메라 제어
├── tests/                               # 단위 테스트
├── docs/                                # 문서
├── build/                               # 빌드 디렉토리
├── CMakeLists.txt                       # CMake 설정
├── setup-dev-environment.sh             # 로컬 설정 스크립트
├── camera_surveillance_requirements.md  # 요구사항 문서
└── SETUP_MANAGER.md                     # 이 파일
```

---

## 🔍 설치 검증

설치 후 모든 도구가 제대로 설치되었는지 확인:

```bash
# C++ 컴파일러
g++ --version

# CMake
cmake --version

# GDB
gdb --version

# Valgrind
valgrind --version

# Doxygen
doxygen --version

# Qt5
pkg-config --modversion Qt5Core

# OpenCV
pkg-config --modversion opencv4
```

---

## 🐳 Docker를 이용한 개발

Docker 컨테이너에서 개발할 경우:

```bash
# Dockerfile 빌드
docker build -t camera-surveillance .

# 컨테이너 실행
docker run -it --rm camera-surveillance

# VS Code에서 원격 컨테이너 개발
# .devcontainer/devcontainer.json 작성 후 Remote Containers 확장 사용
```

---

## 📝 문제 해결 (Troubleshooting)

### Q: CMake 설정 실패
```bash
# 해결책: 빌드 디렉토리 초기화
rm -rf build
mkdir build
cd build
cmake ..
```

### Q: Qt 라이브러리를 찾을 수 없음
```bash
# 해결책: Qt 경로 확인
find /usr -name "Qt5Config.cmake"
pkg-config --cflags-only-I Qt5Core
```

### Q: OpenCV 버전 불일치
```bash
# 해결책: 설치된 OpenCV 확인
pkg-config --modversion opencv4
apt-cache policy libopencv-dev
```

### Q: Valgrind 메모리 검사 오류
```bash
# 해결책: glibc 심볼 포함
valgrind --tool=memcheck --leak-check=full ./build/client
```

---

## 📚 추가 리소스

- **CMake 문서**: https://cmake.org/documentation/
- **Qt 문서**: https://doc.qt.io/
- **OpenCV 문서**: https://docs.opencv.org/
- **GDB 사용 가이드**: https://sourceware.org/gdb/onlinedocs/
- **Doxygen 문서**: https://www.doxygen.nl/

---

## ✅ 체크리스트

개발 환경 설정 후 확인해야 할 항목:

- [ ] 모든 빌드 도구 설치 확인
- [ ] CMake 프로젝트 빌드 성공
- [ ] 단위 테스트 실행 성공
- [ ] VS Code에서 IntelliSense 작동 확인
- [ ] 디버그 구성 테스트 완료
- [ ] Valgrind로 메모리 누수 검사 실행

---

## 📞 지원

문제가 발생하면:
1. 이 문서의 "문제 해결" 섹션 확인
2. 요구사항 문서(`camera_surveillance_requirements.md`) 참고
3. GitHub Issues에 버그 리포트 제출

---

**마지막 수정**: 2026-07-07  
**버전**: 1.0
