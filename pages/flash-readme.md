# OpenTyrian on ESP32 — firmware flashing notes

OpenTyrian is a port of the classic DOS game *Tyrian* to ESP32-P4. This readme
explains what the web flasher (ESP Launchpad) writes and how to recover or
flash by hand.

## What gets flashed

Each board is flashed with a single **merged image** written at `0x0`. It
carries these parts at their fixed offsets:

| Address   | Part              | Contents                                   |
|-----------|-------------------|--------------------------------------------|
| `0x02000` | bootloader        | ESP32-P4 second-stage bootloader (P4 boots from 0x2000) |
| `0x08000` | partition table   | Partition table (factory app @ 0x10000)    |
| `0x10000` | app               | The OpenTyrian firmware                    |
| `0x310000`| storage           | Game data (LittleFS) — required on a fresh board |

The game-data partition (last part) holds the assets the game loads at
startup. It is included in the merged image; re-flashing it on every update is
harmless.

## Boards

- **ESP32-P4 Function EV Board** (1024x600 RGB) — and the newer
  **ESP32-P4X-C5-Function-EV-Board** (latest revision, same firmware).
- **M5Stack Tab5** (1280x720 MIPI-DSI, touch).

Pick the board's own flash link from the
[landing page](index.html) — each board has a dedicated config.

## After flashing

The board reboots into the game automatically:

1. The title screen appears.
2. Control it with a **USB keyboard** (on ESP32-P4) or the **touch screen**
   (on the M5Stack Tab5): arrow keys to move, Space to fire, Enter to change
   weapon, Esc to pause.
3. The serial console (115200 baud) prints boot marks and audio
   initialisation — useful to confirm the firmware is alive.

## Troubleshooting

- **Screen stays black**: watch the serial console for boot messages. If
  nothing appears, hold BOOT while resetting to enter download mode and
  re-flash. A corrupt app image shows a checksum error in the boot log —
  re-flash and make sure every part completes.
- **No keyboard response**: the game reads a USB HID keyboard through the
  board's USB host port; try another keyboard (some hub-connected keyboards
  need more power than the board supplies).
- **No sound**: audio is initialised at boot (look for `ES8311` / `I2S`
  messages in the console). On the ESP32-P4 the ES8311 codec drives the
  speaker.
- **Bricked board**: re-flash the merged image for your board from the
  [releases page](https://github.com/georgik/OpenTyrian/releases), or use
  `esptool.py`/`espflash` with the parts above.

## Source & builds

- Source: https://github.com/georgik/OpenTyrian
- CI: `.github/workflows/launchpad-pages.yml` refreshes the images behind this
  config on every release; `.github/workflows/build.yml` builds the firmware.
- The flashing interface is [ESP Launchpad](https://github.com/espressif/esp-launchpad)
  by Espressif (minimal-launchpad mode).