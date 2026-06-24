# micropython-docker-builder
Docker Image for build micropython firmware with custom modules (Esp32,RPi-pico...)

```bash Build Image
docker compose build
```

```bash  Build Firmware
docker compose up
```


```yaml ESP32
services:
  build:
    image: 'build-mpy'
    build:
      context: './docker'
      dockerfile: 'Dockerfile'
    container_name: 'build-micropython'
    environment:
      BUILD_VERBOSE: 1
      BOARD: 'ESP32_GENERIC'
      USER_C_MODULES: '/opt/micropython/CUSTOM_MODULES'
    volumes:
      - "./build-ESP32_GENERIC:/opt/micropython/ports/esp32/build-ESP32_GENERIC"
      - "./CUSTOM_MODULES:/opt/micropython/CUSTOM_MODULES"
    command: "'make -C ports/esp32 all'"
```

```yaml RPI_PICO
services:
  build:
    image: 'build-mpy'
    build:
      context: './docker'
      dockerfile: 'Dockerfile'
    container_name: 'micropython-build'
    environment:
      BUILD_VERBOSE: 1
      BOARD: 'RPI_PICO'
      USER_C_MODULES: '/opt/micropython/CUSTOM_MODULES'
      CFLAGS_EXTRA: ''
    volumes:
      - "./build-RPI_PICO:/opt/micropython/ports/rp2/build-RPI_PICO"
      - "./CUSTOM_MODULES:/opt/micropython/CUSTOM_MODULES"
    command: "'make -C ports/rp2 all'"
```
```bash

$ python -m esptool --chip esp32c3 -b 460800 --before default_reset --after hard_reset write_flash --flash_mode dio --flash_size 4MB --flash_freq 80m 0x0 build/ESP32_GENERIC_C3//bootloader/bootloader.bin 0x8000 build/ESP32_GENERIC_C3/partition_table/partition-table.bin 0x10000  build/ESP32_GENERIC_C3/micropython.bin
```
