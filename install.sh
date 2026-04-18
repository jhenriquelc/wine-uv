#!/bin/env bash

set -e

WINEPREFIX="${HOME}/.pywine"

source initialize-prefix.sh
source yes-or-no.sh

if [ -d "$WINEPREFIX" ]; then
    echo "WINE prefix detected in ~/.pywine."
    if ! yes-or-no "Would you like to reinstall anyway?"; then
        exit 1
    fi

    rm -r "$WINEPREFIX"
fi

initialize-prefix "$WINEPREFIX"

cp -i wuv wuvw wuvx wuv-wine ~/.local/bin
