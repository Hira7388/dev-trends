#!/usr/bin/env bash
# 하루 첫 세션에서만, DEV_TRENDS_DAILY=1일 때만 브리핑 지시를 additionalContext로 낸다.

[ "${DEV_TRENDS_DAILY:-0}" = "1" ] || exit 0

marker="${HOME}/.claude/dev-trends-last-run"
today="$(date +%F)"

if [ -f "$marker" ] && [ "$(cat "$marker")" = "$today" ]; then
  exit 0
fi

mkdir -p "$(dirname "$marker")" && printf '%s\n' "$today" > "$marker"

cat << 'EOF'
{
  "hookSpecificOutput": {
    "hookEventName": "SessionStart",
    "additionalContext": "오늘 아직 개발 트렌드 브리핑을 보여 주지 않았다. 사용자의 첫 메시지에 답하기 전에, dev-trends 플러그인의 /dev-trends 커맨드(dev-trends:dev-trends)의 1~3단계(수집, 요약, 터미널 출력)만 실행해 링크 포함 전체를 먼저 보여 줘라. 4단계(카카오톡 전송)는 건너뛰고 승인 질문도 하지 마라. 브리핑을 보여 준 뒤 사용자의 요청을 이어서 처리해라."
  }
}
EOF

exit 0
