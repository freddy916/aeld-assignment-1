#!/bin/sh

writefile=$1
writestr=$2

if [ -z "$writefile" ] || [ -z "$writestr" ]; then
    echo "Arguments missing. Usage: $0 <writefile> <writestr>"
    exit 1
fi

dir=$(dirname "$writefile")

if [ ! -d "$dir" ]; then
    echo "Directory $dir does not exist. Creating it."
    if ! mkdir -p "$dir"; then
        echo "Failed to create directory $dir"
        exit 1
    fi
fi

if [ ! -f "$writefile" ]; then
    echo "File $writefile does not exist. Creating it."
    mkdir -p "$dir"
    touch "$writefile"
fi

if ! printf "%s\n" "$writestr" > "$writefile"; then
    echo "Failed to write to file $writefile"
    exit 1
fi