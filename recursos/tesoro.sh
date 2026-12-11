#!/bin/bash
# tesoro.sh · Clase 03 · crea un laberinto de carpetas con pistas en ~/tesoro
set -e
base=~/tesoro
rm -rf "$base"; mkdir -p "$base"/{bosque/{cueva,rio/{puente,orilla}},ciudad/{plaza,mercado/{puesto1,puesto2}},montana/cima/.secreto}
echo "Pista 1: El tesoro no está en la ciudad. Andá al bosque y buscá donde corre el agua (usá cd y ls)." > "$base/pista1.txt"
echo "Pista 2: Desde acá, subí dos niveles y entrá a la cueva (cd ../../cueva). Leé el archivo con cat." > "$base/bosque/rio/orilla/pista2.txt"
echo "Pista 3: Lo que buscás está en la cima de la montaña, pero escondido (ls -a)." > "$base/bosque/cueva/pista3.txt"
echo "Pista 4: ¡Lo encontraste! Ahora creá una carpeta con tu nombre en ciudad/plaza usando una ruta relativa desde acá." > "$base/montana/cima/.secreto/tesoro.txt"
echo "Nada por aquí..." > "$base/ciudad/mercado/puesto2/nada.txt"
echo "Laberinto creado en $base. Empezá con: cd ~/tesoro && cat pista1.txt"
