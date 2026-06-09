#!/bin/bash

# 1. Guard-rail: Ensure both arguments are passed
if [ $# -ne 2 ]; then
    echo "Error: Missing arguments." >&2
    echo "Usage: $0 <writefile> <writestr>" >&2
    exit 1
fi

writefile=$1
writestr=$2

# 2. Extract the directory path from the full file path string
# (e.g., /tmp/aesd-data/test.txt -> /tmp/aesd-data)
destdir=$(dirname "$writefile")

# 3. Create the directory tree if it doesn't exist yet
mkdir -p "$destdir"

# 4. Attempt to write/overwrite the string to the file
echo "$writestr" > "$writefile"

# 5. Check if the file creation actually succeeded using the exit status variable
if [ $? -ne 0 ]; then
    echo "Error: File could not be created or written to." >&2
    exit 1
fi

exit 0