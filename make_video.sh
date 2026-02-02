#!/bin/bash

# --- Config ---
IMAGE="img.jpg"       # your image file
AUDIO="song.wav"    # your generated music file
OUTPUT="[TRP1] Danny - Generated Video.mp4"  # final MP4 name

# Check if files exist
if [ ! -f "$IMAGE" ]; then
    echo "❌ Error: Image file '$IMAGE' not found."
    exit 1
fi

if [ ! -f "$AUDIO" ]; then
    echo "❌ Error: Audio file '$AUDIO' not found."
    exit 1
fi

echo "🎬 Creating video from '$IMAGE' + '$AUDIO'..."
echo "⏳ This may take a few seconds..."

# Create MP4 video (show FFmpeg progress)
ffmpeg -loop 1 -i "$IMAGE" -i "$AUDIO" \
    -c:v libx264 -tune stillimage \
    -c:a aac -b:a 192k \
    -pix_fmt yuv420p -shortest "$OUTPUT" -y

# Check if output was created
if [ -f "$OUTPUT" ]; then
    echo "✅ Video created successfully: $OUTPUT"
else
    echo "❌ Failed to create video. Check FFmpeg output above."
fi
