#!/bin/bash
# generar_access_log.sh · Clase 05 · genera un access.log de nginx simulado (600 líneas).
# Con la misma semilla sale siempre el mismo archivo: bash generar_access_log.sh > access.log
RANDOM=${1:-2027}
ips=(190.64.12.8 190.64.12.8 190.64.12.8 190.64.12.8 192.168.1.10 192.168.1.10 192.168.1.10 192.168.1.11 192.168.1.11 192.168.1.15 10.0.0.5 10.0.0.5 10.0.0.7 172.16.4.20 200.40.30.12 200.40.30.12 45.33.22.11 185.220.101.4 185.220.101.4 185.220.101.4)
paginas=(/ / / /index.html /index.html /inscripciones.php /inscripciones.php /css/estilo.css /css/estilo.css /img/logo.png /contacto.html /api/notas)
raras=(/wp-login.php /.env /admin/login.php /phpmyadmin/ /.git/config)
agentes=("Mozilla/5.0 (X11; Linux x86_64) Firefox/133.0" "Mozilla/5.0 (Windows NT 10.0) Chrome/131.0" "curl/8.11.1" "Mozilla/5.0 (Android 14) Chrome/131.0")
seg=$((8*3600))
for i in $(seq 1 600); do
  seg=$((seg + RANDOM % 40))
  hora=$(printf '%02d:%02d:%02d' $((seg/3600)) $((seg%3600/60)) $((seg%60)))
  ip=${ips[RANDOM % ${#ips[@]}]}
  if [ "$ip" = 185.220.101.4 ] || [ "$ip" = 45.33.22.11 ]; then
    pag=${raras[RANDOM % ${#raras[@]}]}; cod=404; ag="python-requests/2.32"
    [ "$pag" = /admin/login.php ] && cod=403
  else
    pag=${paginas[RANDOM % ${#paginas[@]}]}; ag=${agentes[RANDOM % ${#agentes[@]}]}
    r=$((RANDOM % 20))
    if [ $r -lt 15 ]; then cod=200; elif [ $r -lt 18 ]; then cod=304; elif [ $r -lt 19 ]; then cod=404; else cod=500; fi
  fi
  bytes=$(( cod == 200 ? 500 + RANDOM % 9000 : (cod == 304 ? 0 : 150 + RANDOM % 200) ))
  printf '%s - - [15/Mar/2027:%s -0300] "GET %s HTTP/1.1" %s %s "-" "%s"\n' "$ip" "$hora" "$pag" "$cod" "$bytes" "$ag"
done
