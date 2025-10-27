#!/bin/bash

# Script to create a backup of a file with a random name

# Check if a file argument is provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <file_to_backup>"
    echo "Example: $0 myfile.txt"
    exit 1
fi

# Get the file to backup
file_to_backup="$1"

# Check if the file exists
if [ ! -f "$file_to_backup" ]; then
    echo "Error: File '$file_to_backup' does not exist."
    exit 1
fi

# Generate a random name for the backup
random_name=$(mktemp --suffix="_$(basename "$file_to_backup")_backup")

# Create the backup
cp "$file_to_backup" "$random_name"

echo "Backup created: $random_name"