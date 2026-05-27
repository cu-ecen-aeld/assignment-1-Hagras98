#!/bin/bash

if [ $# -lt 2 ]; then
    echo "Needs at least 2 args"
    exit 1
fi

writefile=$1
writestr=$2

touch writefile 2>$1

if [ $? -ne 0 ]; then
    echo "can't create or touch file"
    exit 1
fi

echo $writestr > $writefile 2>/dev/null
