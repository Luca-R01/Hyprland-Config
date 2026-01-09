#!/bin/bash

# Controllo se il servizio è attivo
if systemctl --user is-active --quiet hyprsunset; then
    # SE È ATTIVO (ON)
    text="󱩌"
    tooltip="Hyprsunset Attivo"
    class="active"
else
    # SE È DISATTIVO (OFF)
    text="󰹏 OFF"
    tooltip="Hyprsunset Spento"
    class="inactive"
fi

# Output in formato JSON per Waybar
echo "{\"text\": \"$text\", \"tooltip\": \"$tooltip\", \"class\": \"$class\"}"
