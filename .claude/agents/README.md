# Agent Package Convention

이 프로젝트는 Scrum 프로세스를 여러 역할(agent)로 나누어 운영합니다. 각 역할은 아래 공통 템플릿을 따르는 "agent package"로 정의합니다.

## 구조

```
.claude/agents/
├── README.md                  # 이 문서 (공통 템플릿 설명)
├── <role>.md                  # 등록용 에이전트 정의 (Claude Code가 인식하는 실제 subagent)
└── <role>/                    # <role>.md의 지원 번들 (같은 이름의 디렉토리)
    ├── skills/                # 절차별 skill 문서 — "어떻게 하는가"에 대한 단계별 가이드
    │   └── <skill-name>.md
    ├── scripts/                # 실행 가능한 헬퍼 스크립트 (검증, 집계, 변환 등)
    │   └── <script-name>.sh
    └── reference/              # 고정 참고자료 (용어, 템플릿, 기준표)
        └── <reference-name>.md
```

- **`<role>.md`는 반드시 `.claude/agents/` 바로 아래 평면 파일**이어야 Claude Code의 subagent로 인식됩니다 (`subagent_type: "<role>"`로 호출). 하위 디렉토리에 넣으면 인식되지 않습니다.
- `<role>.md`의 frontmatter(`name`, `description`, `tools`, `model`)와 본문(persona/책임)은 기존 규칙을 따르고, 본문 안에서 `.claude/agents/<role>/skills|scripts|reference/` 경로를 명시적으로 참조해 필요할 때 읽도록 지시합니다.
- **skills**: 절차(procedure) 문서. "언제 이 문서를 참고하는지", "단계", "산출물 형식"을 포함합니다. Scrum 세리머니(백로그 정제, 스프린트 계획, 스토리 작성, 추정, 회고, 스프린트 리뷰)처럼 반복되는 절차를 문서화합니다.
- **scripts**: 사람이 아니라 에이전트가 Bash 도구로 직접 실행하는 헬퍼. 산출물(예: `PRODUCT_BACKLOG.md`)의 형식을 파싱/검증/집계하는 용도로, 부작용 없는(읽기 전용) 스크립트를 우선한다.
- **reference**: 절차와 무관하게 항상 참고하는 고정 지식(용어 정의, INVEST/DoR/DoD, 추정 기준표 등). 프로젝트마다 달라지지 않는 내용.

## 현재 정의된 역할

| Role | 파일 | 상태 | 비고 |
|------|------|------|------|
| Scrum Master | `scrum-master.md` | 활성 | 백로그 소유 + 오케스트레이션. 코드를 직접 작성/리뷰하지 않음. |
| Developer | `developer.md` | 활성 | Scrum Master의 handoff로만 호출됨. 스프린트 백로그 구현 + 단위 테스트 작성/실행. |
| Reviewer | `reviewer.md` | 활성 | Scrum Master의 handoff로만 호출됨. 코드 리뷰 + 통합/인수 테스트 실행. 코드를 직접 수정하지 않음. |

이 프로젝트의 Scrum 프로세스는 순수 agent 간 협업으로 진행됩니다 (`scrum-master.md`의 "The loop" 참고). 사람은 각 스프린트 종료 시 Sprint Report 승인에만 관여합니다 — Developer/Reviewer는 사람과 직접 상호작용하지 않습니다.

Product Owner/QA는 별도 에이전트로 정의하지 않았습니다 — Product Backlog 소유는 Scrum Master가, QA 역할은 Reviewer가 겸합니다.

새 역할을 추가할 때는 `scrum-master.md` + `scrum-master/` 번들(또는 `developer.md`/`reviewer.md`)을 템플릿으로 복사해 이름만 바꾸는 것을 권장합니다.
