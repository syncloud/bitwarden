#!/bin/sh -e

DIR=$( cd "$( dirname "$0" )" && pwd )
BUILD_DIR=${DIR}/../build/snap/vaultwarden

mkdir -p ${BUILD_DIR}/usr
cp -r /usr/lib ${BUILD_DIR}/usr
cp /vaultwarden ${BUILD_DIR}
cp -r ${DIR}/bin ${BUILD_DIR}
cp -r /web-vault ${BUILD_DIR}/..
