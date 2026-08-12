#!/bin/zsh

set -e

echo "=== tar1090 macOS setup ==="
echo

# Check for Homebrew

if ! command -v brew >/dev/null 2>&1; then
echo "Error: Homebrew is not installed."
echo "Install it from https://brew.sh/"
exit 1
fi

# Install readsb if needed

if ! command -v readsb >/dev/null 2>&1; then
echo "Installing readsb..."
brew install readsb
else
echo "readsb is already installed."
fi

# Clone tar1090 if needed

if [ ! -d "$HOME/tar1090" ]; then
echo "Cloning tar1090..."
git clone https://github.com/wiedehopf/tar1090.git "$HOME/tar1090"
else
echo "tar1090 already exists at $HOME/tar1090."
fi

# Create required directories

mkdir -p "$HOME/tar1090/db"
mkdir -p "$HOME/tar1090/html/data"

# Download aircraft database if needed

if [ ! -f "$HOME/tar1090/db/aircraft.csv.gz" ]; then
echo "Downloading aircraft database..."

```
curl -L \
    -o "$HOME/tar1090/db/aircraft.csv.gz" \
    https://github.com/wiedehopf/tar1090-db/raw/master/aircraft.csv.gz
```

else
echo "Aircraft database already exists."
fi

# Enable route lookup

if [ -f "$HOME/tar1090/html/config.js" ]; then
if ! grep -q "Lookup route" "$HOME/tar1090/html/config.js"; then
echo "Note: route lookup configuration was not found in config.js."
fi
fi

echo
echo "=== Setup complete ==="
echo
echo "Start tar1090 with:"
echo
echo "    ./run-tar1090.sh"
echo
echo "Then open:"
echo
echo "    http://localhost:8081"
echo
