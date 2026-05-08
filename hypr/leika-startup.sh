#!/bin/bash

# ==========================================
# SECUENCIA DE IGNICIÓN - LEIKA WORKSTATION
# ==========================================

# 0. Limpiar procesos fantasma (Evita duplicados)
killall -q waybar eww mpvpaper

# Esperar un milisegundo para que la memoria se limpie
sleep 0.5

# 1. Desplegar la telemetría (Waybar)
waybar > /dev/null 2>&1 &

# 2. Desplegar los Cristales
eww open hub_lateral &

# 3. Lanzar el motor cinemático (Fondo del Espacio 1)
mpvpaper -o "loop no-audio --video-align-x=-1" "*" ~/.config/hypr/wallpapers/espacio1.mp4 &

# 4. Iniciar el Centinela de Entornos (Vigía)
~/.config/hypr/vigia.sh &
