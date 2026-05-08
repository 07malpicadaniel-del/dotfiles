#!/bin/bash

function handle {
  # Las comillas evitan el error de sintaxis con los símbolos >>
  if [[ "${1}" == "workspace>>"* ]]; then
    # Extraer el número del espacio de trabajo
    WS=${1#*>>}
    
    # 1. Cambiar el fondo de pantalla con transición suave y recorte inteligente
    if [ -f "$HOME/Pictures/Wallpapers/bg${WS}.jpg" ]; then
        awww img "$HOME/Pictures/Wallpapers/bg${WS}.jpg" --transition-type wipe --transition-angle 30 --transition-duration 0.8 --resize crop
    elif [ -f "$HOME/Pictures/Wallpapers/bg${WS}.png" ]; then
        awww img "$HOME/Pictures/Wallpapers/bg${WS}.png" --transition-type wipe --transition-angle 30 --transition-duration 0.8 --resize crop
    fi

    # 2. Gestionar Entornos Específicos
    if [ "$WS" == "1" ]; then
        # === ESPACIO 1: EL RECIBIDOR ===
        if ! pgrep -f "nwg-dock-hyprland" > /dev/null; then
            nwg-dock-hyprland -p left -a center -i 48 -d &
        fi
        
        if ! pgrep -x "eww" > /dev/null; then
            eww daemon &
            sleep 0.5
        fi
        eww open reloj_central

    elif [ "$WS" == "4" ]; then
        # === ESPACIO 4: CENTRO DE MANDO ===
        if ! pgrep -x "btop" > /dev/null; then
            alacritty --class btop_monitor -e btop &
        fi
        
        # Apagar elementos que no pertenecen aquí
        killall nwg-dock-hyprland
        eww close reloj_central

    elif [ "$WS" == "6" ]; then
        # === ESPACIO 6: HACKING ===
        if ! pgrep -x "cmatrix" > /dev/null; then
            # 1. Despliega la cascada de letras (Fondo estético)
            alacritty --class matrix_bg -e cmatrix -b &
            
            # Pausa táctica para que Hyprland parta la pantalla a la mitad
            sleep 0.2 
            
            # 2. Despliega la terminal de ataque principal (Vacía y lista)
            alacritty &
        fi
        
elif [ "$WS" == "8" ]; then
        # === ESPACIO 8: GAMING HUB ===
        if ! pgrep -x "steam" > /dev/null; then
            steam &
        fi

        if ! pgrep -x "discord" > /dev/null; then
            discord --enable-features=UseOzonePlatform --ozone-platform=wayland > /dev/null 2>&1 &
        fi

elif [ "$WS" == "9" ]; then
        # === ESPACIO 9: SANDBOX EXPERIMENTAL ===
        # Apagamos widgets decorativos para máxima concentración de recursos
        killall nwg-dock-hyprland
        eww close reloj_central

        # Lanzamos una terminal limpia si no hay ninguna corriendo en este espacio
        #if ! pgrep -x "alacritty" > /dev/null; then
        #alacritty &
        #fi

        # Apagar elementos de otros espacios
        killall nwg-dock-hyprland
        eww close reloj_central

    else
        # === CUALQUIER OTRO ESPACIO ===
        # Limpiar la pantalla de widgets específicos si viajamos a otros espacios
        killall nwg-dock-hyprland
        eww close reloj_central
    fi
  fi
}

# Escuchar directamente el núcleo de Hyprland
socat -U - UNIX-CONNECT:$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock | while read -r line; do handle "$line"; done
