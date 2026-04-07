# Sleep Logger (Garmin Connect IQ)

Sleep Logger is a Garmin Connect IQ watch app for collecting overnight heart-rate samples for later sleep analysis.

## Project Structure

- `manifest.xml` — app metadata, permissions, devices
- `source/` — Monkey C source code
- `resources/` — strings and drawables
- `bin/` — compiled `.prg` output

## Build

Set your SDK bin path first:

```bash
SDK_BIN="/Users/slawa/Library/Application Support/Garmin/ConnectIQ/Sdks/connectiq-sdk-mac-9.1.0-2026-03-09-6a872a80b/bin"
```

Compile:

```bash
"$SDK_BIN/monkeyc" -f monkey.jungle -d vivoactive6 -o bin/sleeplogger.prg -y developer_key -w
```

Export package for store upload:

```bash
"$SDK_BIN/monkeyc" -f monkey.jungle -d vivoactive6 -e -o sleep-logger.iq -y developer_key -r -w
```

## Run in Simulator

```bash
"$SDK_BIN/ConnectIQ.app/Contents/MacOS/simulator"
"$SDK_BIN/monkeydo" bin/sleeplogger.prg vivoactive6
```

## Upload

For Garmin Developer Dashboard (`Add New App`), upload:

- `sleep-logger.iq`
