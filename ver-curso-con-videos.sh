#!/usr/bin/env bash
# Abre el curso desde un servidor local para que los videotutoriales se vean dentro de las páginas.
# Uso: bash ver-curso-con-videos.sh   (Ctrl+C para detenerlo)
cd "$(dirname "$0")"
echo "Curso en http://localhost:8000  (Ctrl+C para cerrar)"
( sleep 1; xdg-open http://localhost:8000 2>/dev/null || open http://localhost:8000 2>/dev/null ) &
python3 -m http.server 8000
