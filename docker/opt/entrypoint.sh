#!/bin/bash
set -e

ESP_IDF_PATH=${ESP_IDF_PATH:-/opt/esp-idf}
MICROPYTHON_DIR=${MICROPYTHON_DIR:-/opt/micropython}

echo "--- MicroPython Build Starter ---"
if [[ "$BOARD" == ESP32* ]] || [[ "$@" == *"ports/esp32"* ]]; then
    if [ -f "${ESP_IDF_PATH}/export.sh" ]; then
        source "${ESP_IDF_PATH}/export.sh" > /dev/null 2>&1
        echo "[OK] ESP-IDF activated for $BOARD"
    else
        echo "[ERROR] ESP-IDF not found! ESP32 build will fail."
        exit 1
    fi
else
    echo "[INFO] Skipping ESP-IDF activation (not an ESP32 target)"
fi

if [ -d "${BUILD_DIR}" ]; then
    cd "${BUILD_DIR}"
fi

function fix_permissions() {
    if [ -n "$HOST_UID" ]; then
        chown -R "$HOST_UID:$HOST_GID" . 2>/dev/null || true
    fi
}
trap fix_permissions EXIT

CMD=$(echo "$@" | sed "s/^'//;s/'$//")

echo "------------------------------------------------------------------------------------------------------------------"
echo "[RUN] $CMD"
#exec bash -c "$CMD"
$CMD
