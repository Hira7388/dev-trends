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

## 카카오톡 전송 (선택)

PlayMCP의 `KakaotalkChat-MemoChat` 도구가 연결돼 있으면, 전송 전에 확인을 묻고 승인하면 "나와의 채팅"으로 보냅니다. 도구가 없으면 터미널 출력만 합니다.

- 메시지당 200자 한도 때문에 GitHub, Hacker News를 두 통으로 나눠 항목 이름만 보냅니다.
- 카카오톡 전송 도구에 별도 훅을 건 다른 플러그인이 있으면 전송이 막힐 수 있습니다.

## 알려진 한계

- GitHub Trending 페이지가 길어 fetch 도구가 중간에서 자르는 경우가 있습니다. 이때 별 수와 순위가 정확하지 않을 수 있습니다.
- 읽기 전용입니다. 파일을 만들거나 고치지 않습니다.

## 라이선스

MIT
