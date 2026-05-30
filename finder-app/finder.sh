#!/bin/bash

if [ $# -lt 2 ]
then
    echo "specify 2 arguments at least: filesdir and searchstr" >&2
    exit 1
fi

filesdir=$1
searchstr=$2
X=0
Y=0

findout=$(find / -type d -path "*$filesdir" 2>/dev/null)

if [ -z "$findout" ]
then
    echo "directory not found" >&2
    exit 1
fi

grepoutfiles=$(grep -r -l "$searchstr" "$filesdir" 2>/dev/null)
grepoutlines=$(grep -r "$searchstr" "$filesdir" 2>/dev/null)

for line in $grepoutfiles; do
    X=$((X + 1))
done

for line in $grepoutlines; do
    Y=$((Y + 1))
done

echo "The number of files are $X and the number of matching lines are $Y"
