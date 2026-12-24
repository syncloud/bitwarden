#!/bin/sh -ex

DIR=$( cd "$( dirname "$0" )" && pwd )
BUILD_DIR=${DIR}/../build/snap

${BUILD_DIR}/vaultwarden/bin/vaultwarden.sh --version
if grep -qa mimalloc ${BUILD_DIR}/vaultwarden/vaultwarden; then
  exit 1
fi
test -f ${BUILD_DIR}/web-vault/index.html
