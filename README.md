# dev-trends

GitHub Trending과 Hacker News 상위 5개씩을 읽어 한국어로 요약하는 Claude Code 플러그인입니다.

## 설치

```
/plugin marketplace add Hira7388/dev-trends
/plugin install dev-trends@dev-trends-marketplace
/reload-plugins
```

## 사용

```
/dev-trends
```

두 소스를 읽어 터미널에 출력합니다. 페이지가 잘려 요약본에서 가져온 값이면 경고를 붙입니다.

## 하루 첫 작업에 자동 브리핑 (선택, 기본 꺼짐)

환경 변수 `DEV_TRENDS_DAILY=1`을 설정하면, 그날 첫 세션의 첫 메시지에 답하기 전에 브리핑(링크 포함)을 먼저 보여 줍니다. 같은 날 새 세션에서는 다시 뜨지 않습니다. 자동 브리핑은 터미널에만 나오고 카카오톡은 보내지 않습니다.

`~/.claude/settings.json`에 넣는 예:

```json
{ "env": { "DEV_TRENDS_DAILY": "1" } }
```

주의: 브리핑 한 번에 웹 fetch 에이전트만 약 4만 토큰을 쓰고, 이는 본인의 Claude 사용량에서 차감됩니다. 그래서 기본값은 꺼짐입니다. 오늘 표시 여부는 `~/.claude/dev-trends-last-run`에 날짜로 기록됩니다.

## 카카오톡 전송 (선택)

PlayMCP의 `KakaotalkChat-MemoChat` 도구가 연결돼 있으면, 전송 전에 확인을 묻고 승인하면 "나와의 채팅"으로 보냅니다. 도구가 없으면 터미널 출력만 합니다.

- 메시지당 200자 한도 때문에 GitHub, Hacker News를 두 통으로 나눠 항목 이름만 보냅니다.
- 카카오톡 전송 도구에 별도 훅을 건 다른 플러그인이 있으면 전송이 막힐 수 있습니다.

## 알려진 한계

- GitHub Trending 페이지가 길어 fetch 도구가 중간에서 자르는 경우가 있습니다. 이때 별 수와 순위가 정확하지 않을 수 있습니다.
- 읽기 전용입니다. 파일을 만들거나 고치지 않습니다.

## 라이선스

MIT
