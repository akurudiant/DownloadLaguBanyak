#!/bin/bash

# Folder tempat download: berada di folder yang sama dengan script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOWNLOAD_DIR="$SCRIPT_DIR/Lagu_Download"
mkdir -p "$DOWNLOAD_DIR"

# File yang berisi daftar URL
URL_FILE="$SCRIPT_DIR/urls.txt"

# Cek apakah yt-dlp dan ffmpeg terinstall
if ! command -v yt-dlp &> /dev/null; then
    echo "yt-dlp belum terinstall. Install dulu: sudo apt install yt-dlp"
    exit 1
fi

if ! command -v ffmpeg &> /dev/null; then
    echo "ffmpeg belum terinstall. Install dulu: sudo apt install ffmpeg"
    exit 1
fi

# Mulai download
echo "Mulai download lagu..."
yt-dlp -o "$DOWNLOAD_DIR/%(title)s.%(ext)s" -x --audio-format mp3 -a "$URL_FILE"

echo "Selesai! Semua lagu tersimpan di $DOWNLOAD_DIR"

