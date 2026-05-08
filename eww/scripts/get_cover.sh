#!/bin/bash
ART_URL=$(playerctl metadata mpris:artUrl 2>/dev/null)
CACHE_FILE="/tmp/eww_art_url"
COVER_IMG="/tmp/eww_cover.png"

# Si no hay canción o no hay portada, limpiamos
if [ -z "$ART_URL" ]; then
    echo ""
    exit 0
fi

OLD_URL=$(cat "$CACHE_FILE" 2>/dev/null)

# Solo descargar la imagen si la URL de la canción cambió
if [ "$ART_URL" != "$OLD_URL" ]; then
    if [[ "$ART_URL" == file://* ]]; then
        cp "${ART_URL#file://}" "$COVER_IMG"
    elif [[ "$ART_URL" == http* ]]; then
        curl -s "$ART_URL" -o "$COVER_IMG"
    fi
    echo "$ART_URL" > "$CACHE_FILE"
fi

# Devolver la ruta de la imagen a EWW
echo "$COVER_IMG"
