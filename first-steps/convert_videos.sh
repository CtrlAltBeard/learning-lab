#!/bin/bash

# Configure these paths for your own folders
SOURCE_DIR="/path/to/your/mixed-videos"
OUTPUT_DIR="/path/to/your/converted-videos"

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Loop through all video files
for file in "$SOURCE_DIR"/*.{swf,mp4,avi,mpeg,mkv,mov}; do
    # Check if file exists (handles case where no files match)
    [ -e "$file" ] || continue
    
    # Get filename without extension
    filename=$(basename "$file" | sed 's/\.[^.]*$//')
    
    # Convert to MP4 (change to MPEG if you prefer)
    ffmpeg -i "$file" -c:v libx264 -crf 23 -c:a aac -b:a 192k "$OUTPUT_DIR/${filename}.mp4"
    
    echo "✓ Converted: $filename"
done

echo "All done, homie! Quack! 🦆"
