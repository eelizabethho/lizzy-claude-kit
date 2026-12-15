#!/bin/sh
# Mac pop-up titled with the chat's name. Usage: notify.sh <fallback message>, hook JSON on stdin.
# Sent by a small app of our own, because a pop-up shows its sender's icon.
input=$(cat)
transcript=$(printf '%s' "$input" | jq -r '.transcript_path // empty')
message=$(printf '%s' "$input" | jq -r '.message // empty')
title=$(grep '^{"type":"custom-title"' "$transcript" 2>/dev/null | tail -1 | jq -r '.customTitle // empty')
POPUP_MESSAGE="${message:-$1}" POPUP_TITLE="${title:-Claude Code}" \
  "$HOME/.claude/hooks/Claude Pop-ups.app/Contents/MacOS/applet" >/dev/null 2>&1
exit 0
