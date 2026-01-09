#!/bin/bash

updates=$(checkupdates 2>/dev/null)

icon_ok=""
icon_upd=""

if [ -z "$updates" ]; then
  # 0 update: SOLO spunta
  printf '{"text":"%s","tooltip":"Sistema aggiornato","class":"empty"}\n' "$icon_ok"
else
  count=$(echo "$updates" | wc -l)
  tooltip=$(echo "$updates" | awk '{print $1 " -> " $4}' | sed ':a;N;$!ba;s/\n/\\n/g' | sed 's/"/\\"/g')
  # update presenti: icona update + numero
  printf '{"text":"%s %s","tooltip":"%s","class":"updates"}\n' "$icon_upd" "$count" "$tooltip"
fi

