#!/bin/bash

DOCKER_IMAGE_TAG="ubuntu-22.04-onekiwi"
DOCKER_USER="onekiwi"
DOCKER_WORKDIR="/home/${DOCKER_USER}/yocto"
YOCTO_NAME=""

usage() {
  cat <<EOF
Example :
  $ $0 stm32mp13
  $ $0 v2l-bsp-3.0.6
  $ $0 v2l-bsp-3.0.7
  $ $0 v2h-sdk-v5.20
EOF
}

./setup-docker.sh

case "$1" in
    v2l-bsp-3.0.6|v2l-bsp-3.0.7)
        YOCTO_NAME="yocto-$1"
        ;;
    stm32mp13)
        YOCTO_NAME="yocto-$1"
        ;;
    v2h-sdk-v5.20)
        YOCTO_NAME="yocto-$1"
        ;;
    *)
        usage
        exit 0
        ;;
esac

docker run -it --rm \
    --name=onekiwi-yocto \
    --volume $(pwd)/${YOCTO_NAME}:${DOCKER_WORKDIR} \
    "${DOCKER_IMAGE_TAG}"
