#!/bin/bash

# Nombre del monitor. Cámbialo si necesitas.
MONITOR="eDP-1"

# Obtener rotación actual
CURRENT=$(hyprctl -j monitors | jq -r ".[] | select(.name==\"$MONITOR\") | .transform")

# Calcular la siguiente rotación
NEXT=$(( (CURRENT + 1) % 4 ))

# Aplicar nueva rotación
hyprctl keyword monitor "$MONITOR,transform,$NEXT"
