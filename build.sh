#!/bin/bash

# Define source and destination
SRC_DIR="src"
DEST_DIR="public"
SRC_FILE="$SRC_DIR/index.html"
DEST_FILE="$DEST_DIR/index.html"

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Empty the destination file
> "$DEST_FILE"

# Read the main file line by line
while IFS= read -r line; do
    if [[ $line == *"substituent:"* ]]; then
        # Extract the partial file path
        partial_path=$(echo "$line" | awk -F'substituent:' '{print $2}' | sed 's/-->//' | tr -d '[:space:]')
        partial_file="$SRC_DIR/$partial_path"

        if [ -f "$partial_file" ]; then
            # Append the content of the partial file
            cat "$partial_file" >> "$DEST_FILE"
        else
            # If partial not found, append the original line
            printf "%s\n" "$line" >> "$DEST_FILE"
        fi
    else
        # Append the line as is
        printf "%s\n" "$line" >> "$DEST_FILE"
    fi
done < "$SRC_FILE"

echo "Build successful! $DEST_FILE created."