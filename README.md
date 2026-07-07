# Camera Surveillance System

클라이언트-서버 구조의 실시간 RTSP/H.264 비디오 관제 시스템 (C++17, Qt5, OpenCV).

## 문서
- [`camera_surveillance_requirements.md`](camera_surveillance_requirements.md) — 요구사항 문서
- [`instruction.md`](instruction.md) — 코딩/아키텍처 규칙 및 템플릿
- [`PRODUCT_BACKLOG.md`](PRODUCT_BACKLOG.md) — Scrum 제품 백로그
- [`SETUP_MANAGER.md`](SETUP_MANAGER.md) — 개발 환경 설정 가이드

## 빠른 시작
```bash
# 개발 환경 설치 (Ubuntu/Debian)
./setup-dev-environment.sh
# 개발 환경 설치 (macOS)
./setup-dev-environment-macos.sh

# 빌드
mkdir build && cd build
cmake ..
make
```

## 현재 상태
프로젝트 구조 스켈레톤 단계입니다. 실제 구현은 `PRODUCT_BACKLOG.md`를 기준으로 진행됩니다.
