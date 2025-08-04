#!/bin/bash

# Configuración inicial
eww update spotify_status="Stopped" spotify_title="No Song" spotify_artist="No artist" spotify_cover="" spotify_visible="false"

# Tamaño deseado para la imagen redimensionada (ajusta según necesites)
IMAGE_WIDTH=80
IMAGE_HEIGHT=80

while true; do
  status=$(playerctl --player=spotify status 2>/dev/null)
  
  # Solo actualizar si el estado es Playing/Paused
  if [[ "$status" == "Playing" || "$status" == "Paused" ]]; then
    title=$(playerctl --player=spotify metadata title 2>/dev/null || echo "No song")
    artist=$(playerctl --player=spotify metadata artist 2>/dev/null || echo "No artist")
    cover_url=$(playerctl --player=spotify metadata mpris:artUrl 2>/dev/null)

    # Directorios y rutas de archivos
    img_path="/tmp/spotify_cover.jpg"
    resized_img_path="/tmp/spotify_cover_resized.jpg"
    
    if [[ -n "$cover_url" ]]; then
      # Descargar solo si la URL ha cambiado
      if [[ ! -f "$img_path" || "$(cat /tmp/cover_url.txt 2>/dev/null)" != "$cover_url" ]]; then
        curl -s "$cover_url" -o "$img_path"
        echo "$cover_url" > /tmp/cover_url.txt
        
        # Redimensionar la imagen (requiere ImageMagick)
        if command -v convert &>/dev/null; then
          convert "$img_path" -resize "${IMAGE_WIDTH}x${IMAGE_HEIGHT}" "$resized_img_path"
        else
          # Si no tiene ImageMagick, usar la imagen original
          cp "$img_path" "$resized_img_path"
          echo "Instala ImageMagick para redimensionamiento automático: sudo apt install imagemagick"
        fi
      fi
      
      # Usar la imagen redimensionada si existe, sino la original
      if [[ -f "$resized_img_path" ]]; then
        cover_to_use="$resized_img_path"
      else
        cover_to_use="$resized_img_path"
      fi
    else
      cover_to_use=""
    fi

    # Actualizar variables de EWW
    eww update spotify_status="$status"
    eww update spotify_title="$title"
    eww update spotify_artist="$artist"
    eww update spotify_cover="$cover_to_use"
    eww update spotify_visible=true
  else
    eww update spotify_visible=false
  fi

  sleep 2  # Intervalo de actualización
done