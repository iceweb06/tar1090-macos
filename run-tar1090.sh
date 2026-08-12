#!/bin/zsh

# Create required directories
mkdir -p "$HOME/tar1090/html/data"

# Start readsb
readsb \
  --device-type rtlsdr \
  --freq 1090000000 \
  --gain auto \
  --interactive \
  --write-json-every 1 \
  --write-json="$HOME/tar1090/html/data" &

READSB_PID=$!

# Give readsb a moment to start
sleep 2

# Start the local tar1090 web server
cd "$HOME/tar1090/html" || exit 1

python3 -m http.server 8081 > /tmp/tar1090-http.log 2>&1 &

HTTP_PID=$!

# Clean up both processes when the script exits
cleanup() {
    echo
    echo "Stopping tar1090..."

    kill "$HTTP_PID" 2>/dev/null
    kill "$READSB_PID" 2>/dev/null

    wait "$HTTP_PID" 2>/dev/null
    wait "$READSB_PID" 2>/dev/null

    echo "Stopped."
}

trap cleanup INT TERM EXIT

echo
echo "tar1090 is running."
echo "Open http://localhost:8081 in your browser."
echo
echo "Press Ctrl+C to stop."
echo

# Keep the script running while readsb is alive
wait "$READSB_PID"
