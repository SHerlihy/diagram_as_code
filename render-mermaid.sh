#!/bin/bash

# Simple script to render Mermaid.js diagrams using mermaid-cli via npx

# Check if input file is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <input_file.mmd> [output_file.svg/png]"
    exit 1
fi

INPUT_FILE="$1"
# Default output file name replaces .mmd with .svg
OUTPUT_FILE="${2:-${INPUT_FILE%.mmd}.svg}"

# Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: File '$INPUT_FILE' not found."
    exit 1
fi

echo "Rendering '$INPUT_FILE' to '$OUTPUT_FILE'..."

# Execute mermaid-cli via npx
# We use --quiet to reduce output noise
npx -y @mermaid-js/mermaid-cli -i "$INPUT_FILE" -o "$OUTPUT_FILE"

if [ $? -eq 0 ]; then
    echo "Success! Diagram saved to $OUTPUT_FILE"
else
    echo "Error: Rendering failed."
    exit 1
fi
