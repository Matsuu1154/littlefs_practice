#!/bin/bash

TARGET_DIR="${1:-.}"

find "$TARGET_DIR" -type f -name "*.rpm" | while read -r rpmfile
do
    echo "$rpmfile"
done
