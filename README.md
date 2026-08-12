# tar1090 on macOS with RTL-SDR V4

A small macOS helper setup for running [readsb](https://github.com/wiedehopf/readsb) with [tar1090](https://github.com/wiedehopf/tar1090) and an RTL-SDR dongle.

This project is intentionally simple: readsb decodes the live ADS-B signals, tar1090 provides the web interface, and Python's built-in HTTP server serves the interface locally.

## What this does

```text
RTL-SDR V4
   ↓
readsb
   ↓
aircraft.json
   ↓
tar1090 web interface
   ↓
http://localhost:8081
```

The aircraft database (`aircraft.csv.gz`) supplies static aircraft metadata such as registration and type. It is **not** the live flight-route source. Route lookup is handled separately by tar1090's route API when `Lookup route` is enabled.

## Requirements

- macOS (Intel or Apple Silicon)
- RTL-SDR dongle, e.g. RTL-SDR Blog V4
- Homebrew
- Python 3
- Internet access for the initial tar1090/database download

## Quick start

### 1. Install Homebrew

Install Homebrew from https://brew.sh/ if it is not already installed.

### 2. Download this project

Clone this repository or download it as a ZIP.

### 3. Run setup

From the project directory:

```bash
chmod +x setup.sh run-tar1090.sh
./setup.sh
```

The setup script:

- installs `readsb` with Homebrew if needed;
- clones `tar1090` into `~/tar1090` if needed;
- downloads `aircraft.csv.gz` from the `tar1090-db` repository;
- enables tar1090 route lookup in its current defaults.

### 4. Start the receiver

```bash
./run-tar1090.sh
```

The script starts `readsb`, writes JSON data to `~/tar1090/html/data/`, starts Python's built-in web server on port 8081, and opens:

http://localhost:8081

## Route lookup

In tar1090, open Settings and make sure **Lookup route** is enabled.

A route shown by tar1090 is separate from the ADS-B position data received directly by your RTL-SDR. A wrong origin/destination does not necessarily mean the SDR or antenna is wrong; it can be a route-lookup mismatch.

## Useful files

```text
~/tar1090/html/data/aircraft.json
~/tar1090/db/aircraft.csv.gz
/tmp/tar1090-http.log
```

`aircraft.json` is the live readsb output. The upstream readsb documentation notes that the file is normally refreshed about once per second when using the JSON output option. See the readsb JSON documentation for the format and database-enriched fields.

## Stopping

Press `Ctrl+C` in the terminal running the script.

## Notes

This is a community helper script, not an official macOS installer for tar1090.

The tar1090 project documents a macOS setup based on a Homebrew readsb installation, a tar1090 checkout, the aircraft database, and a simple Python HTTP server. This repository packages that approach into a small repeatable setup.

## License

MIT. This helper code is original to this repository. `readsb`, `tar1090`, and the aircraft database remain under their respective upstream licenses and terms.
