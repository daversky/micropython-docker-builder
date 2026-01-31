FROM ubuntu:25.04

LABEL description="MicroPython build environment for ESP32 and RPi Pico"

ENV DEBIAN_FRONTEND="noninteractive" \
    ESP_IDF_PATH="/opt/esp-idf" \
    MICROPYTHON_DIR="/opt/micropython" \
    MICROPYTHON_BUILD_CLEAN="yes"

ENV PATH="${ESP_IDF_PATH}/tools:${PATH}"

RUN apt update && \
    apt install -y --no-install-recommends apt-utils git zip unzip wget curl ca-certificates && \
    apt install -y --no-install-recommends  pkg-config build-essential make cmake libffi-dev libbsd-dev libncurses-dev libusb-1.0-0-dev && \
    apt install -y --no-install-recommends gcc-arm-none-eabi libnewlib-arm-none-eabi libstdc++-arm-none-eabi-newlib && \
    apt install -y --no-install-recommends python3 python3-pip python3-venv && \
    apt autoremove -y && \
    rm -rf /var/lib/apt/lists/*

RUN update-alternatives --install /usr/bin/python python /usr/bin/python3 10

ENV ESP_IDF_BRANCH="v5.4.2"

RUN mkdir -pv ${ESP_IDF_PATH} && \
    cd ${ESP_IDF_PATH} && \
    git clone https://github.com/espressif/esp-idf.git . -b ${ESP_IDF_BRANCH} && \
    git submodule update --init --recursive && \
    ./install.sh

ENV MICROPYTHON_BRANCH="v1.26.1"

RUN mkdir -pv ${MICROPYTHON_DIR} && \
    cd ${MICROPYTHON_DIR} && \
    git clone https://github.com/micropython/micropython.git . -b ${MICROPYTHON_BRANCH} && \
    git submodule update --init --recursive  && \
    cd ${MICROPYTHON_DIR}/mpy-cross && \
    make

COPY opt/entrypoint.sh /opt/entrypoint.sh
RUN chmod +x /opt/entrypoint.sh

WORKDIR ${MICROPYTHON_DIR}

ENTRYPOINT ["/opt/entrypoint.sh"]