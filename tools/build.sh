#!/usr/bin/env bash
# Build one OpenTyrian board.  Usage: tools/build.sh <board>
#   boards: esp32-p4x-c5-function-ev-board | m5stack-tab5
#
# espbrew-node layout: each board folder under boards/ is a self-contained
# ESP-IDF project with its target pinned in its own sdkconfig.defaults — there
# is no shared sdkconfig to switch and no `idf.py set-target` step. The generic
# components (game engine, SDL BSP abstraction, audio, BSPs) live in the
# repo-root components/ directory and are shared by every board.
#
# Source the ESP-IDF export script first.
set -euo pipefail

BOARD="${1:-}"
case "$BOARD" in
    esp32-p4x-c5-function-ev-board|m5stack-tab5) ;;
    *) echo "usage: $0 <esp32-p4x-c5-function-ev-board|m5stack-tab5>" >&2; exit 2 ;;
esac

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
: "${IDF_PATH:?source the ESP-IDF export script first (export.sh)}"

# A stale generated sdkconfig would shadow sdkconfig.defaults (kconfig policy:
# "use sdkconfig"), so always start from the board's defaults.
rm -f "$ROOT/boards/$BOARD/sdkconfig"

idf.py -C "$ROOT/boards/$BOARD" \
    -DSDKCONFIG="$ROOT/boards/$BOARD/sdkconfig" \
    -DSDKCONFIG_DEFAULTS="sdkconfig.defaults" \
    build