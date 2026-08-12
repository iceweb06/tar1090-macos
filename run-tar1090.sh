#!/bin/zsh

# Create required directories
mkdir -p "$HOME/tar1090/html/data"

# Start readsb
readsb \
  --device-type rtlsdr \
  --freq 1090000000 \
  --gain auto \
  --db-file="$HOME/tar1090/db/aircraft.csv.gz" \
  --db-file-lt \
  --interactive \
  --write-json-every 1 \
  --write-json="$HOME/tar1090/html/data" &

READSB_PID=$!

# Give readsb time to start
sleep 2

# Start tar1090 web server
cd "$HOME/tar1090/html" || exit 1

python3 -m http.server 8081 > /tmp/tar1090-http.log 2>&1 &

HTTP_PID=$!

# Give the web server time to start
sleep 2

# Open tar1090
open "http://localhost:8081"

# Stop everything cleanly when the script exits
cleanup() {
    kill "$HTTP_PID" 2>/dev/null
    kill "$READSB_PID" 2>/dev/null
}

trap cleanup INT TERM EXIT

# Keep running while readsb is running
wait "$READSB_PID"
