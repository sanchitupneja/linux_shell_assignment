#!/bin/bash
# -------------------------------------------------------------
# Script Name : download.sh
# Purpose     : Download a file using wget and save it to folder.
# Author      : Sanchit
# Date        : 15 Nov 2025
# -------------------------------------------------------------

FILE_URL="https://example.com/sample.pdf"
DOWNLOAD_DIR="$HOME/Downloads/Automation"

mkdir -p "$DOWNLOAD_DIR"

FILE_NAME=$(basename "$FILE_URL")

wget -O "$DOWNLOAD_DIR/$FILE_NAME" "$FILE_URL"

echo "Download completed!"
echo "Saved to: $DOWNLOAD_DIR/$FILE_NAME"
