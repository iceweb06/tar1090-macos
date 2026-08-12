#!/bin/zsh
set -e

TAR1090_DIR="$HOME/tar1090"
DATA_DIR="$TAR1090_DIR/html/data"

mkdir -p "$DATA_DIR"

readsb \
  --device-type rtlsdr \
  --freq 1090000000 \
  --gain auto \
  --db-file="$TAR1090_DIR/db/aircraft.csv.gz" \
  --db-file-lt \
  --interactive \
  --write-json-every 1 \
  --write-json="$DATA_DIR" &

READSB_PID=$!

cleanup() {
  kill "$READSB_PID" 2>/dev/null || true
}
trap cleanup EXIT INT TERM

sleep 2
cd "$TAR1090_DIR/html"
python3 -m http.server 8081 >/tmp/tar1090-http.log 2>&1 &
HTTP_PID=$!
trap 'kill "$HTTP_PID" 2>/dev/null || true; cleanup' EXIT INT TERM

sleep 2
open "http://localhost:8081"

wait "$READSB_PID"
