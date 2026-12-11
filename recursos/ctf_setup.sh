#!/bin/bash
# ctf_setup.sh · Comodín U5 · SOLO en una VM de laboratorio descartable. Planta 5 malas configuraciones con banderas.
[ "$(id -u)" -eq 0 ] || { echo "Ejecutar con sudo en una VM de práctica"; exit 1; }
read -rp "Esto debilita la seguridad de ESTA máquina. ¿Es una VM de práctica? (si/no) " r; [ "$r" = si ] || exit 1
mkdir -p /srv/compartido && chmod 777 /srv/compartido && echo "FLAG{777_nunca}" > /srv/compartido/flag1.txt
cp /usr/bin/find /usr/local/bin/buscar && chmod u+s /usr/local/bin/buscar && echo "FLAG{suid_peligroso}" > /root/flag2.txt
useradd -m -s /bin/bash invitado && passwd -d invitado >/dev/null && echo "FLAG{cuenta_sin_clave}" > /home/invitado/flag3.txt
echo "DB_PASS=FLAG{secreto_a_la_vista}" > /opt/app.env && chmod 644 /opt/app.env
apt-get install -y netcat-openbsd >/dev/null 2>&1
nohup bash -c 'while true; do echo "FLAG{puerto_innecesario}" | nc -lN 31337; done' >/dev/null 2>&1 &
echo "CTF listo. Restaurá la instantánea al terminar."
