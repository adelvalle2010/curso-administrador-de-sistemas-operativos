@echo off
rem Abre el curso desde un servidor local para que los videotutoriales se vean dentro de las paginas.
cd /d "%~dp0"
echo Curso en http://localhost:8000  (cerrar esta ventana para detenerlo)
start "" http://localhost:8000
py -m http.server 8000 || python -m http.server 8000
