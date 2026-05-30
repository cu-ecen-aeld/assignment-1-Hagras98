#!/bin/bash

if [ $# -lt 2 ]; then
    echo "Needs at least 2 args" >&2
    exit 1
fi

writefile=$1
writestr=$2

touch $writefile

if [ $? -ne 0 ]; then
    echo "can't create or touch file" >&2
    exit 1
fi

echo $writestr > $writefile 2>/dev/null
