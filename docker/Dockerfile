FROM debian:trixie

LABEL description="MicroPython build environment for ESP32 and RPi Pico"

ENV DEBIAN_FRONTEND="noninteractive"

RUN apt update && \
    apt install -y --no-install-recommends apt-utils git zip unzip wget curl ca-certificates sudo && \
    apt install -y --no-install-recommends pkg-config build-essential make cmake libffi-dev libbsd-dev libncurses-dev libusb-1.0-0-dev && \
    apt install -y --no-install-recommends gcc-arm-none-eabi libnewlib-arm-none-eabi libstdc++-arm-none-eabi-newlib && \
    apt install -y --no-install-recommends python3 python3-pip python3-venv && \
    update-alternatives --install /usr/bin/python python /usr/bin/python3 10 && \
    apt autoremove -y && \
    rm -rf /var/lib/apt/lists/*

ENV ESP_IDF_PATH="/opt/esp-idf" \
    MICROPYTHON_DIR="/opt/micropython" \
    PICO_SDK_PATH="/opt/micropython/lib/pico-sdk" \
    PATH="/opt/esp-idf/tools:${PATH}"

ENV ESP_IDF_BRANCH="v5.5.2"

RUN mkdir -pv ${ESP_IDF_PATH} && cd ${ESP_IDF_PATH} && \
    git clone --recursive https://github.com/espressif/esp-idf.git . -b ${ESP_IDF_BRANCH} && \
    ./install.sh && \
    rm -rf /root/.espressif/dist && \
    rm -rf ${ESP_IDF_PATH}/examples && \
    rm -rf ${ESP_IDF_PATH}/docs

ENV MICROPYTHON_BRANCH="master"

RUN mkdir -pv ${MICROPYTHON_DIR} && \
    cd ${MICROPYTHON_DIR} && \
    git clone --recursive https://github.com/micropython/micropython.git . -b ${MICROPYTHON_BRANCH} && \
    cd /opt && \
    git clone --recursive https://github.com/raspberrypi/picotool.git && \
    cd /opt/picotool && \
    mkdir build && cd build && cmake -DPICO_SDK_PATH=${PICO_SDK_PATH} .. && \
    make && make install && \
    picotool version && \
    cd /opt/picotool && rm -rf picotool && \
    cd ${MICROPYTHON_DIR} && \
    make -C mpy-cross

COPY opt/entrypoint.sh /opt/entrypoint.sh
RUN chmod +x /opt/entrypoint.sh

WORKDIR ${MICROPYTHON_DIR}

ENTRYPOINT ["/opt/entrypoint.sh"]