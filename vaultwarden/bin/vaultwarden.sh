#!/bin/bash -e
DIR=$( cd "$( dirname "${BASH_SOURCE[0]}" )" && cd .. && pwd )
LIBS=$(echo ${DIR}/usr/lib/*-linux-gnu* | tr ' ' ':')
LOADER=$(ls ${DIR}/usr/lib/*-linux-gnu*/ld-linux*.so* | head -1)
exec "${LOADER}" --library-path "${LIBS}" ${DIR}/vaultwarden "$@"
