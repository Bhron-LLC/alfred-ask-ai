#!/bin/zsh
# Usage: ask.sh <chatgpt|claude> <send|draft> [prompt...]
# Opens a new chat in the signed-in desktop app with the prompt filled in.
# "send" also presses Return in that app's composer. No API key involved.

app="$1"; mode="$2"; shift 2
prompt="$*"

case "$app" in
  chatgpt) bundle="com.openai.codex";                 appname="ChatGPT"; base="codex://new?prompt=" ;;
  claude)  bundle="com.anthropic.claudefordesktop";   appname="Claude";  base="claude://claude.ai/new?surface=chat&source=alfred&q=" ;;
  *) echo "unknown app: $app" >&2; exit 1 ;;
esac

# No prompt: just bring the app forward.
if [[ -z "${prompt// }" ]]; then
  open -b "$bundle"
  exit 0
fi

enc=$(/usr/bin/osascript -l JavaScript -e 'function run(a){return encodeURIComponent(a[0])}' "$prompt")
open -b "$bundle" "${base}${enc}"

[[ "$mode" == "send" ]] || exit 0

# Wait for the app to be frontmost and the composer to fill, then press Return.
# Only presses Return if that exact app is in front, so it never types into something else.
/usr/bin/osascript - "$bundle" "${ALFRED_AI_SEND_DELAY:-0.8}" <<'APPLESCRIPT'
on run argv
  set targetID to item 1 of argv
  set settle to (item 2 of argv) as real
  tell application "System Events"
    repeat 40 times
      try
        if bundle identifier of (first process whose frontmost is true) is targetID then exit repeat
      end try
      delay 0.1
    end repeat
    delay settle
    if bundle identifier of (first process whose frontmost is true) is targetID then
      key code 36
    end if
  end tell
end run
APPLESCRIPT
