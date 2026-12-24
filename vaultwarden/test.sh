#!/bin/sh -ex

DIR=$( cd "$( dirname "$0" )" && pwd )
BUILD_DIR=${DIR}/../build/snap

${BUILD_DIR}/bin/vaultwarden --version
if grep -qa mimalloc ${BUILD_DIR}/bin/vaultwarden; then
  exit 1
fi
test -f ${BUILD_DIR}/web-vault/index.html
