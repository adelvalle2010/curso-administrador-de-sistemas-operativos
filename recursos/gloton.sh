#!/bin/bash
# gloton.sh · Clase 12 · lanza procesos que consumen CPU con nombres disfrazados (se detienen solos a los 15 min)
for nombre in actualizador_fotos indexador sincro_nube; do
    cp /bin/bash "/tmp/$nombre"
    ( "/tmp/$nombre" -c 'end=$((SECONDS+900)); while [ $SECONDS -lt $end ]; do :; done' & ) 
done
cp /bin/sleep /tmp/calculo_secreto
( /tmp/calculo_secreto 900 & )
echo "Hay procesos glotones sueltos. Encontralos con top o ps aux --sort=-%cpu"
