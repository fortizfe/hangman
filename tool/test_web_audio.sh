#!/usr/bin/env bash
# Runs the browser test as a web app in headless Chrome: `flutter test
# --platform chrome` stalls while loading with Flutter 3.50 (CI and macOS).
set -euo pipefail
cd "$(dirname "$0")/.."

chrome=${CHROME_EXECUTABLE:-google-chrome}
command -v "$chrome" >/dev/null || chrome='/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
tmp=$(mktemp -d)

flutter build web -t test/data/services/web_audio_sound_effect_player_test.dart \
  -o "$tmp/web" --no-web-resources-cdn --no-wasm-dry-run

python3 -I -m http.server 8765 --bind 127.0.0.1 --directory "$tmp/web" >/dev/null 2>&1 &
server=$!
"$chrome" --headless=new --user-data-dir="$tmp/profile" --no-first-run \
  --enable-logging=stderr --v=0 http://127.0.0.1:8765/ >"$tmp/log" 2>&1 &
browser=$!
trap 'kill $server $browser 2>/dev/null || true' EXIT

for _ in $(seq 60); do
  grep -qE 'All tests passed|Some tests failed' "$tmp/log" && break
  sleep 1
done
grep CONSOLE "$tmp/log" || cat "$tmp/log"
grep -q 'All tests passed' "$tmp/log"
