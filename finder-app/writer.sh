#!/bin/sh

# Check if both arguments are provided
if [ $# -lt 2 ]; then
    echo "Error: Missing arguments."
    echo "Usage: $0 <writefile> <writestr>"
    exit 1
fi

writefile=$1
writestr=$2

# Extract the directory path from writefile
writedir=$(dirname "$writefile")

# Create the directory if it doesn't exist
mkdir -p "$writedir"

# Try to write the string to the file
echo "$writestr" > "$writefile"

# Check if the file was successfully created
if [ ! -f "$writefile" ]; then
    echo "Error: Could not create file '$writefile'"
    exit 1
fi

exit 0
