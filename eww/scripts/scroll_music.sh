#!/bin/bash
TEXT=$(playerctl metadata --format '{{title}} - {{artist}}' 2>/dev/null)
[ -z "$TEXT" ] && echo "No Media" && exit 0

MAX_LEN=22 # Máximo de letras permitidas antes de cortar

if [ ${#TEXT} -le $MAX_LEN ]; then
    echo "$TEXT" # Si el texto es corto, lo muestra normal
else
    # Si es largo, le añadimos un separador y aplicamos matemática de rotación
    TEXT=" $TEXT  • "
    LEN=${#TEXT}
    
    # Obtenemos el tiempo en milisegundos y calculamos la posición
    TICKS=$(($(date +%s%N)/400000000))
    INDEX=$(( TICKS % LEN ))

    SCROLLED="${TEXT:$INDEX:$MAX_LEN}"
    
    # Efecto pac-man (lo que sale por la izquierda, entra por la derecha)
    if [ ${#SCROLLED} -lt $MAX_LEN ]; then
        REMAIN=$(( MAX_LEN - ${#SCROLLED} ))
        SCROLLED="${SCROLLED}${TEXT:0:$REMAIN}"
    fi
    echo "$SCROLLED"
fi
