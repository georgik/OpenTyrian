# ESP Launchpad Setup for OpenTyrian

This document describes how web-based flashing for OpenTyrian works and how to
maintain it.

## Overview

OpenTyrian uses Espressif's hosted **ESP Launchpad** in *minimal-launchpad*
mode. Users flash the firmware straight from their browser (Web Serial) — no
software installation required.

The flashing UI is **not** hosted by this repository. Espressif hosts it at:

```
https://espressif.github.io/esp-launchpad/minimal-launchpad/?flashConfigURL=<TOML_URL>
```

This repository only hosts:

- **Per-board flash configs** — `pages/*.toml` (one minimal-launchpad config per
  board; the format is `multipart = true` + a single `chip` + `image.<chip>.parts`
  / `image.<chip>.addresses`).
- **A landing page** — `pages/index.html` (board list → per-board flash links).
- **A flash readme** — `pages/flash-readme.md`.
- **The firmware images** — published under `/firmware/` by CI from the latest
  GitHub release (merged binaries, flashed at `0x0`).

The `.github/workflows/launchpad-pages.yml` workflow assembles that site and
deploys it to GitHub Pages. It no longer clones the esp-launchpad app or runs
`npm install`.

## Board configs

Each board gets its own TOML in `pages/` because the minimal-launchpad is
single-board per config. Current boards:

| Config file                          | Chip      | Board                                        |
|--------------------------------------|-----------|----------------------------------------------|
| `opentyrian-esp32-p4-function-ev.toml` | `esp32p4` | ESP32-P4 Function EV Board (incl. P4X-C5)    |
| `opentyrian-m5stack-tab5.toml`         | `esp32p4` | M5Stack Tab5                                 |

A config looks like this:

```toml
esp_toml_version = 1.0
supported_apps = ["OpenTyrian"]
multipart = true
chip = "esp32p4"

[OpenTyrian]
readme.text = "https://georgik.github.io/OpenTyrian/flash-readme.md"
console_baudrate = 115200

image.esp32p4.parts = [
    "https://georgik.github.io/OpenTyrian/firmware/opentyrian-latest-esp32_p4_function_ev_board.bin",
]
image.esp32p4.addresses = ["0x0"]
```

The `chip` value must match the `image.<chip>` key (lowercased, hyphens
stripped) and the chip esptool-js reports for the connected device.

## Firmware images

The merged binaries are built by `.github/workflows/build.yml` and published to
GitHub releases by `.github/workflows/release.yml` as
`opentyrian-<tag>-<board>.bin`. The launchpad workflow downloads the latest
release's binaries and republishes them under `/firmware/` with stable
`opentyrian-latest-<board>.bin` names, so the TOML image URLs never change.

## One-time GitHub Pages setup

Enable GitHub Pages for the repository with the source set to **GitHub
Actions** (Settings → Pages). The workflow deploys on every push to `main` that
touches `pages/**`, on every published release, and on manual dispatch.

## How it works

1. **Build**: CI builds each board and produces a merged binary (bootloader +
   partition table + app + storage at their offsets).
2. **Release**: merged binaries and zip packages are uploaded to GitHub
   releases.
3. **Launchpad workflow**: downloads the latest release binaries, assembles the
   `pages/` site + `/firmware/` images, and deploys to GitHub Pages.
4. **Web flashing**: the hosted minimal-launchpad reads the board's TOML,
   downloads the merged image, and flashes it over Web Serial.

## Troubleshooting

- **CORS issues**: all URLs (the TOML itself included) must be publicly
  accessible. GitHub Pages serves them with `Access-Control-Allow-Origin: *`.
- **Board not flashing**: confirm the connected chip matches the config's
  `chip` value; the launchpad warns on a mismatch.
- **Serial port**: ensure your browser supports Web Serial (Chrome/Edge
  recommended).