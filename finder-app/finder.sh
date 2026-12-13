#!/bin/sh

filesdir=$1
searchstr=$2

if [ -z "$filesdir" ] || [ -z "$searchstr" ]; then
    echo "Error: files directory or search string is empty"
    exit 1
fi

if [ ! -d "$filesdir" ]; then
    echo "Error: $filesdir is not a directory"
    exit 1
fi

echo "The number of files are $(find "$filesdir" -type f | wc -l) and the number of matching lines are $(grep -r -F -- "$searchstr" "$filesdir" | wc -l)"