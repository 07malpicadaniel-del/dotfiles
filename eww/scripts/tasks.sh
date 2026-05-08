#!/bin/bash
FILE="$HOME/.config/eww/tasks.txt"

# Crear el archivo si no existe por seguridad
[ ! -f "$FILE" ] && touch "$FILE"

if [ "$1" == "get" ]; then
    # Leer el archivo y convertirlo a un Array JSON puro para EWW
    printf "["
    first=1
    while IFS= read -r line; do
        [ -z "$line" ] && continue
        [ $first -eq 0 ] && printf ","
        printf "\"%s\"" "$line"
        first=0
    done < "$FILE"
    printf "]\n"

elif [ "$1" == "edit" ]; then
    # Abre Alacritty como una ventana flotante para editar el archivo
    alacritty -T "Gestor CRUD" -e nano "$FILE"
fi
