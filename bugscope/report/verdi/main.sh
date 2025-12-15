#!/bin/bash

if [ $# != 3 ]; then
    echo "Usage: ./main.sh <tkName> <file> <line>"
    exit 1
fi

TKNAME="$1"
FILE="$2"
LINE="$3"

DIR=$(dirname $(readlink -f -n "$0"))
WEBGUI_DIR=$(readlink -f -n "$DIR"/..)
VERDI_WORKING_DIR="$WEBGUI_DIR"/verdiws

mkdir -p "$VERDI_WORKING_DIR"

cd "$DIR"

./_exist.tcl "$TKNAME"
if [[ $? != 0 ]]; then
    # echo $1 not exist, then launch it
    ./_launch.tcl "$VERDI_WORKING_DIR" "$TKNAME" "$FILE"
fi

./_exist.tcl "$TKNAME"
if [[ $? == 0 ]]; then
    # echo $1 exists
    ./_fileline.tcl "$TKNAME" "$FILE" "$LINE"
    if [[ $? == 1 ]]; then
    	exit 0
    fi
fi

exit 1

