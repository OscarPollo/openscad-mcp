#!/bin/sh
set -eu

display="${XVFB_DISPLAY:-:99}"
screen="${XVFB_SCREEN:-1280x1024x24}"

Xvfb "$display" -screen 0 "$screen" -nolisten tcp >/tmp/xvfb.log 2>&1 &
xvfb_pid=$!

cleanup() {
    kill "$xvfb_pid" 2>/dev/null || true
}

trap cleanup EXIT INT TERM

export DISPLAY="$display"

exec "$@"