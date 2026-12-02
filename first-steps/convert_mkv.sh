#!/bin/bash

# Configure these paths for your own folders
SOURCE_DIR="/path/to/your/videos"
OUTPUT_DIR="$SOURCE_DIR"  # Same folder (replaces MKVs with MP4s)

# Validate source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Count MKV files
MKV_COUNT=$(find "$SOURCE_DIR" -type f -name "*.mkv" | wc -l)
echo "Found $MKV_COUNT MKV files to convert."

if [ "$MKV_COUNT" -eq 0 ]; then
    echo "No MKV files found. Exiting."
    exit 0
fi

# Convert all MKV files, preserving folder structure
find "$SOURCE_DIR" -type f -name "*.mkv" | while read -r mkv_file; do
    # Get the output path (same folder, .mp4 extension)
    mp4_file="${mkv_file%.mkv}.mp4"
    
    echo "Converting: $mkv_file → $mp4_file"
    
     ffmpeg -y -i "$mkv_file" \
    -c:v libx264 -preset fast -crf 22 \
    -c:a aac -b:a 192k \
    "$mp4_file" < /dev/null
    
    if [ $? -eq 0 ]; then
        echo "✓ Success: $mp4_file"
    else
        echo "✗ Failed: $mp4_file"
    fi
done

echo "Conversion complete!"
