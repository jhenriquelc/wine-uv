#!/bin/env bash

set -e

WINEPREFIX="${HOME}/.pywine"

source yes-or-no.sh
if yes-or-no "Remove WINE prefix at \"${WINEPREFIX}\"?"; then
    rm -rf "$WINEPREFIX"
fi

rm -f ~/.local/bin/wuv ~/.local/bin/wuvw ~/.local/bin/wuvx ~/.local/bin/wuv-wine
