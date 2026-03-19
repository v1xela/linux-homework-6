#!/bin/bash

user=$(whoami)
file="/etc/passwd"

while [ $# -gt 0 ]; do
    case "$1" in
        -f)
            if [ -z "$2" ]; then
                echo "Error: write the name oof the file" >&2
                exit 1
            else
                file="$2"
                shift 2
            fi
            ;;
        *)
            if [ -n "$2" ]; then
                echo "Error: too many arguments" >&2
                exit 1
            fi
            user="$1"
            shift
            ;;
    esac
done

if [ ! -f "$file" ]; then
    echo "Error: no such file found: $file" >&2
    exit 2
fi

home_dir=$(grep "^$user:" "$file" | cut -d: -f6)

if [ -z "$home_dir" ]; then
    echo "Error: user $user not found in file $file" >&2
    exit 1
else
    echo "$home_dir"
    exit 0
fi
