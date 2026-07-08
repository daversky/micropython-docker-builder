#!/bin/bash
set -e

ESP_IDF_PATH=${ESP_IDF_PATH:-/opt/esp-idf}
MICROPYTHON_DIR=${MICROPYTHON_DIR:-/opt/micropython}

function micropy_define() {
  local FILE_PATH="boards/${BOARD}/mpconfigboard.h"
  if [ -f "${FILE_PATH}" ]; then
    while IFS='=' read -r env_var env_val; do
      if [ -n "$env_val" ]; then
        if grep -qF "$env_var" "$FILE_PATH"; then
          sed -i "s|#define ${env_var}.*|#define ${env_var} (${env_val})|g" "$FILE_PATH"
        else
          echo "#define ${env_var} (${env_val})" >> "$FILE_PATH"
        fi
        cat $FILE_PATH | grep ${env_var}
      fi
    done < <(env | grep '^MICROPY_')
  fi
}

function rp2040() {
  export BOARD="RPI_PICO"
  cd "${MICROPYTHON_DIR}/ports/rp2"
  make -j8 all
}

function esp32() {
  export BOARD="ESP32_GENERIC"
  source "${ESP_IDF_PATH}/export.sh" > /dev/null 2>&1
  cd "${MICROPYTHON_DIR}/ports/esp32"
  micropy_define
  make -j8 all
}

function esp32c3() {
  export BOARD="ESP32_GENERIC_C3"
  source "${ESP_IDF_PATH}/export.sh" > /dev/null 2>&1
  cd "${MICROPYTHON_DIR}/ports/esp32"
  micropy_define
  make -j8 all
}

function esp32s3() {
  export BOARD="ESP32_GENERIC_S3"
  source "${ESP_IDF_PATH}/export.sh" > /dev/null 2>&1
  cd "${MICROPYTHON_DIR}/ports/esp32"
  micropy_define
  make -j8 all
}

#if [[ "$BOARD" == ESP32* ]] || [[ "$@" == *"ports/esp32"* ]]; then
#    if [ -f "${ESP_IDF_PATH}/export.sh" ]; then
#        source "${ESP_IDF_PATH}/export.sh" > /dev/null 2>&1
#        echo "[OK] ESP-IDF activated for $BOARD"
#    else
#        echo "[ERROR] ESP-IDF not found! ESP32 build will fail."
#        exit 1
#    fi
#else
#    echo "[INFO] Skipping ESP-IDF activation (not an ESP32 target)"
#fi
#
#if [ -d "${BUILD_DIR}" ]; then
#    cd "${BUILD_DIR}"
#fi

function fix_permissions() {
    if [ -n "$HOST_UID" ]; then
        chown -R "$HOST_UID:$HOST_GID" . 2>/dev/null || true
    fi
}
trap fix_permissions EXIT
echo "--- MicroPython Build Starter ---"
CMD=$(echo "$@" | sed "s/^'//;s/'$//")
echo "------------------------------------------------------------------------------------------------------------------"
echo "[RUN] $CMD"
#exec bash -c "$CMD"
$CMD
