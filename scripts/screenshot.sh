#!/usr/bin/env bash
# Takes screenshot.png and screenshot-dark.png of Vim running in a terminal.
# ttyd shows the terminal in a web page and playwright-cli captures the page,
# so macOS does not need to allow Accessibility or Screen Recording.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
port=7682
session=brutalist-vim-screenshot
ttyd_pid=

cleanup() {
  playwright-cli -s="$session" close >/dev/null 2>&1 || true
  if [ -n "$ttyd_pid" ]; then kill "$ttyd_pid" 2>/dev/null || true; fi
}
trap cleanup EXIT

# Show playwright-cli's output only when it fails.
pw() {
  local out
  out="$(playwright-cli -s="$session" "$@" 2>&1)" || { echo "$out" >&2; return 1; }
}

# take <theme> <page background> <output file>
take() {
  # The page background fills the gap around the terminal.
  ttyd --interface 127.0.0.1 --port "$port" \
    -t fontFamily=Menlo -t fontSize=14 -t rendererType=dom \
    -t disableResizeOverlay=true -t "theme={\"background\":\"$2\"}" \
    vim --clean -n --cmd "set runtimepath^=$repo" --cmd "let g:theme='$1'" \
    -u "$repo/scripts/screenshot.vim" "$repo/scripts/sample.c" \
    >/dev/null 2>&1 &
  ttyd_pid=$!

  curl -s -o /dev/null --retry 30 --retry-connrefused --retry-delay 1 \
    "http://127.0.0.1:$port/"

  pw run-code "async page => {
    const context = await page.context().browser().newContext({
      viewport: { width: 1200, height: 640 },
      deviceScaleFactor: 2,
    });
    const terminal = await context.newPage();
    await terminal.goto('http://127.0.0.1:$port/');
    await terminal.getByText('sample.c').first().waitFor();
    await terminal.waitForTimeout(1000);
    await terminal.screenshot({ path: '$3' });
    await context.close();
  }"

  kill "$ttyd_pid"
  wait "$ttyd_pid" 2>/dev/null || true
  ttyd_pid=
}

pw open about:blank
take brutalist '#fffff8' "$repo/screenshot.png"
take brutalist-dark '#333333' "$repo/screenshot-dark.png"
