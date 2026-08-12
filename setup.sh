#!/bin/zsh
set -e

TAR1090_DIR="$HOME/tar1090"

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required. Install it from https://brew.sh/"
  exit 1
fi
if ! command -v python3 >/dev/null 2>&1; then
  echo "Python 3 is required. Install it with Homebrew:"
  echo "  brew install python"
  exit 1
fi
if ! command -v readsb >/dev/null 2>&1; then
  echo "Installing readsb with Homebrew..."
  brew install readsb
else
  echo "readsb is already installed."
fi

if [ ! -d "$TAR1090_DIR/.git" ]; then
  echo "Cloning tar1090..."
  git clone --depth 1 https://github.com/wiedehopf/tar1090 "$TAR1090_DIR"
else
  echo "tar1090 already exists at $TAR1090_DIR"
fi

mkdir -p "$TAR1090_DIR/db" "$TAR1090_DIR/html/data"

echo "Downloading aircraft database..."
curl -L --fail --silent --show-error \
  -o "$TAR1090_DIR/db/aircraft.csv.gz" \
  https://github.com/wiedehopf/tar1090-db/raw/csv/aircraft.csv.gz

# Enable tar1090's route lookup in the current UI defaults.
DEFAULTS="$TAR1090_DIR/html/defaults.js"
if grep -q "let useRouteAPI = false;" "$DEFAULTS"; then
  sed -i '' 's/let useRouteAPI = false;/let useRouteAPI = true;/' "$DEFAULTS"
fi

# Keep the route API at tar1090's current default endpoint if the variable exists.
# No adsb.lol override is applied here.

echo
echo "Setup complete. Run:"
echo "  $HOME/tar1090-macos/run-tar1090.sh"
