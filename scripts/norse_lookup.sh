#!/bin/bash

DATA_DIR="./data"
if [ -z "$1" ]; then
  echo "Usage: $0 <deity_name>"
  exit 1
fi

QUERY=$(echo "$1" | tr '[:upper:]' '[:lower:]')
FILE="$DATA_DIR/$QUERY.txt"

if [ -f "$FILE" ]; then
  cat "$FILE"
else
  echo "No entry found for '$1'."
fi
