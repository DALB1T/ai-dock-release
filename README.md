# AI DOCK

윈도우 작업 표시줄에서 쓰는 AI 코딩 도우미 실행기 (개인 프로젝트).

- 작업 표시줄 칩: 사용량 게이지, 초기화까지 남은 시간
- 패널: 세션 목록, 채팅, 작업 상자, 허락·질문 카드, 차트·카드·표 등 꾸밈 형식
- 여러 AI: Claude Code, ChatGPT(Codex), Antigravity, 그리고 무료로 쓸 수 있는 OpenCode · Kilo · GitHub Copilot
- 한도가 끝나면 다른 AI로 자동 전환, 모델을 바꿔도 대화가 그대로 이어짐

## 설치

PowerShell에서 한 줄로 (로그인 필요 없음):

```powershell
irm https://raw.githubusercontent.com/DALB1T/ai-dock-release/main/install-online.ps1 | iex
```

또는 직접:

1. [Releases](../../releases/latest) 에서 `AiDock-win-x64.zip` 을 받아 압축을 풉니다.
2. 폴더 안의 `설치.cmd` 를 두 번 누릅니다.

필요한 것: 윈도우 10 1809 이상 64비트 또는 윈도우 11, [Claude Code](https://docs.claude.com/claude-code), Git for Windows.

서명되지 않은 개인 프로그램이라 처음에 윈도우 경고가 뜰 수 있습니다. 설치 마법사가 안내합니다.

## 업데이트

v1.0.12부터는 **자동 업데이트**가 기본으로 켜져 있습니다. 새 버전이 나오면 내려받아 두었다가, 작업 중인 대화가 없을 때 저절로 바꿉니다 (대화는 그대로 이어짐). 설정에서 "알림만 표시"로 바꿀 수 있습니다.

v1.0.11 이하를 쓰고 있다면 이 버전만 한 번 직접 받아 설치해 주세요. 그 뒤로는 자동으로 업데이트됩니다.

## 알림

- Claude Code · Anthropic · OpenAI · Google · GitHub 의 공식 제품이 아닙니다.
- 소스 코드는 공개하지 않고, 설치 파일만 배포합니다.
