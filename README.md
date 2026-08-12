# tar1090 on macOS with RTL-SDR

**The easiest way to run tar1090 on macOS with an RTL-SDR.**

This project provides a simple, native macOS setup for **ADS-B aircraft tracking** using:

* **RTL-SDR / RTL-SDR V4** — SDR receiver
* **readsb** — ADS-B decoder
* **tar1090** — aircraft tracking web interface

No Linux VM, Docker, or Raspberry Pi required.

## How it works

```text
RTL-SDR V4
    ↓
  readsb
    ↓
aircraft.json
    ↓
 tar1090
    ↓
http://localhost:8081
```

`readsb` receives and decodes live ADS-B signals from the RTL-SDR. `tar1090` reads the resulting aircraft data and provides the web interface.

The Python HTTP server included with macOS/Python serves the tar1090 interface locally.

## Requirements

* macOS — Intel or Apple Silicon
* RTL-SDR dongle — for example, RTL-SDR Blog V4
* [Homebrew](https://brew.sh/)
* Python 3
* Internet access for the initial setup

## Quick Start

### 1. Install Homebrew

If Homebrew is not already installed, install it from [brew.sh](https://brew.sh/).

### 2. Download this repository

Clone the repository or download it as a ZIP.

### 3. Run the setup script

From the project directory:

```bash
chmod +x setup.sh run-tar1090.sh tar1090.command
./setup.sh
```

The setup script will:

* Install `readsb` with Homebrew if it is not already installed
* Clone `tar1090` into `~/tar1090` if it is not already present
* Create the required directories
* Download the aircraft database if it is not already present

### 4. Start tar1090

The easiest way on macOS is to double-click:

```text
tar1090.command
```

This starts `readsb`, starts the local tar1090 web server, and opens the web interface automatically.

You can also start it from Terminal:

```bash
./run-tar1090.sh
```

Open:

**http://localhost:8081**

You should now see your live ADS-B aircraft traffic.

## Route Lookup

tar1090 can display additional information such as flight routes using its route lookup functionality.

In tar1090:

**Settings → Lookup route**

Make sure it is enabled if you want route information.

### Important

Route information is **not transmitted as part of the basic ADS-B position data** received by your RTL-SDR.

The aircraft database provides relatively static information such as:

* Registration
* Aircraft type
* Other aircraft metadata

Route information is obtained separately through tar1090's route lookup system.

Therefore, an incorrect or missing route does **not necessarily mean that your RTL-SDR, antenna, or reception is malfunctioning.**

## Useful Files

The main files used by this setup are:

```text
~/tar1090/html/data/aircraft.json
~/tar1090/db/aircraft.csv.gz
/tmp/tar1090-http.log
```

### `aircraft.json`

This is the live aircraft data produced by `readsb`.

### `aircraft.csv.gz`

This is the aircraft database used to provide additional aircraft metadata.

### `tar1090-http.log`

The local Python HTTP server log.

## Troubleshooting

### `readsb: command not found`

Make sure Homebrew is installed and run:

```bash
brew install readsb
```

Then run:

```bash
./setup.sh
```

### No RTL-SDR device detected

Make sure:

1. The RTL-SDR dongle is connected to the Mac.
2. The antenna is connected to the dongle.
3. No other SDR application is currently using the device.

You can check connected USB devices with:

```bash
system_profiler SPUSBDataType
```

Look for your RTL-SDR device.

### No aircraft are showing

Check the following:

* The RTL-SDR is connected.
* The antenna is connected.
* The antenna is suitable for the 1090 MHz ADS-B band.
* The antenna is positioned as high and unobstructed as practical.
* You are in an area with aircraft traffic.
* `readsb` is running without errors.

### The browser cannot connect to `localhost:8081`

Make sure the launcher is still running.

You can check whether port `8081` is already being used:

```bash
lsof -i :8081
```

If another application is using the port, stop that application before starting tar1090.

### Aircraft are visible but routes are missing

Check:

**tar1090 → Settings → Lookup route**

Route information is obtained separately from the live ADS-B reception, so missing route information does not necessarily indicate a reception problem.

## Stopping

If tar1090 was started from Terminal, press:

```text
Ctrl+C
```

in the terminal running the script.

If it was started by double-clicking `tar1090.command`, close the Terminal window after stopping the receiver.

## What This Project Is

This repository is a **community macOS helper setup** for running tar1090 with an RTL-SDR.

It does not replace or modify the upstream `readsb` or `tar1090` projects.

Instead, it packages the required components into a simple macOS workflow:

```text
RTL-SDR
   +
readsb
   +
tar1090
   +
aircraft database
   ↓
Simple macOS ADS-B receiver
```

The goal is to make running tar1090 on macOS straightforward without requiring a Linux machine, Raspberry Pi, virtual machine, or Docker setup.

## Upstream Projects

This project relies on several excellent open-source projects:

* [readsb](https://github.com/wiedehopf/readsb)
* [tar1090](https://github.com/wiedehopf/tar1090)
* [tar1090-db](https://github.com/wiedehopf/tar1090-db)

Please refer to the upstream projects for their documentation, licensing, and technical details.

## License

This helper code is released under the MIT License.

`readsb`, `tar1090`, and the aircraft database are separate projects and remain subject to their respective licenses and terms.
