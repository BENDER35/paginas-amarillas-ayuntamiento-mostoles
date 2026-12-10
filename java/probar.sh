#!/bin/bash
# Prueba la versión Java (Linux): compila y ejecuta búsquedas reales.
set -eu
cd "$(dirname "$0")/.."
fallos=0
comprobar() { # descripcion, patron esperado, salida
  if printf '%s' "$3" | grep -qi -- "$2"; then echo "OK  $1"; else echo "FALLO $1 (se esperaba: $2)"; printf '%s\n' "$3" | head -20; fallos=$((fallos+1)); fi
}
./java/compilar.sh
S1=$(cd java && java -jar buscador.jar --buscar "Monteserin" 2>&1 || true)
# nota: sin datos/ junto al jar, se pasa --csv desde la raiz en las demas pruebas
comprobar "busca concejal sin tilde (csv explicito)" "Gabriel Monteser" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Monteserin)"
comprobar "busca el 010" "91 647 17 10" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar 010)"
comprobar "busca alcalde por cargo" "Manuel Bautista" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Alcalde)"
comprobar "busca por area sin acentos" "Raquel Guerrero" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar 'bienestar social')"
comprobar "sin resultados no rompe" "sin resultados" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar xyznoexiste)"
comprobar "listar todo incluye centralita" "91 664 75 00" "$(java -jar java/buscador.jar --csv datos/contactos.csv --listar)"
comprobar "salida JSON valida" '"nombre":"Manuel Bautista' "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Bautista --json | tr -d '\n')"
comprobar "modo interactivo (buscar y salir)" "Emilia Plaza" "$(printf '1\nEmilia Plaza\n0\n' | java -jar java/buscador.jar --csv datos/contactos.csv)"
cd java && javac -encoding UTF-8 -d /tmp/clases-test ../java/src/PaginasAmarillasMostoles.java && java -cp /tmp/clases-test PaginasAmarillasMostoles --ayuda >/dev/null && echo "OK  arranque por clase + --ayuda"
[ "$fallos" -eq 0 ] && echo "TODO OK (Java)" || { echo "FALLOS: $fallos"; exit 1; }
