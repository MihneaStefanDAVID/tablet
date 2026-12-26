<img src="icon.png" width="96" alt="Tablet icon">

# Tablet

**Shows and controls an Android tablet in a window on your Mac, with one double-click.**

Plug in the tablet over USB, open the app, and the tablet's screen appears on the Mac. You can click, scroll and type into it with the Mac's mouse and keyboard. No Terminal needed.

## What happens when you open it

1. It asks `adb` whether an Android device is connected and authorized.
2. If there is none, a dialog tells you to plug in the tablet and allow USB debugging.
3. If there is one, it starts [scrcpy](https://github.com/Genymobile/scrcpy) in the background with `--stay-awake`, so the tablet doesn't go to sleep while plugged in.

The mirroring itself is done by scrcpy. This app is a small AppleScript launcher around it.

> **Tablet or [Tablet Display](https://github.com/MihneaStefanDAVID/tablet-display)?**
> *Tablet* shows the **tablet's screen on the Mac**.
> *Tablet Display* does the opposite: it uses the tablet as an **extra screen for the Mac**.

## Requirements

- macOS with [Homebrew](https://brew.sh)
- `brew install scrcpy` and `brew install --cask android-platform-tools` (provides `adb`)
- An Android device with **USB debugging** turned on (Settings → Developer options)

## Build

```bash
./build.sh
open dist/Tablet.app
```

## Troubleshooting

- **"No Android device found"**: unlock the tablet and accept the "Allow USB debugging?" prompt, then try again.
- **No window appears**: read the log at `/tmp/scrcpy-launcher.log`.
- **More than one Android device connected**: unplug the others, because the app doesn't choose between devices.

## Files

| File | Purpose |
| --- | --- |
| `Tablet.applescript` | The whole app |
| `build.sh` | Compiles it into `dist/Tablet.app` and adds the icon |
