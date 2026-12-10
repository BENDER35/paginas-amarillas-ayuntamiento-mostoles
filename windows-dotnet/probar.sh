#!/bin/bash
# Prueba la versión .NET (compilable también en Linux). En Windows: probar.bat
set -eu
cd "$(dirname "$0")/.."
PROJ=windows-dotnet/PaginasAmarillasMostolesWindows/PaginasAmarillasMostolesWindows.csproj
fallos=0
comprobar() {
  if printf '%s' "$3" | grep -qi -- "$2"; then echo "OK  $1"; else echo "FALLO $1 (se esperaba: $2)"; printf '%s\n' "$3" | head -20; fallos=$((fallos+1)); fi
}
dotnet build "$PROJ" -c Release -v q --nologo >/tmp/dotnet-build-mostoles.log 2>&1 || { cat /tmp/dotnet-build-mostoles.log; exit 1; }
DLL=$(find windows-dotnet/PaginasAmarillasMostolesWindows/bin/Release -name 'PaginasAmarillasMostoles.dll' | head -1)
comprobar "busca concejal sin tilde" "Gabriel Monteser" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Monteserin)"
comprobar "busca el 010" "91 647 17 10" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar 010)"
comprobar "busca alcalde por cargo" "Manuel Bautista" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Alcalde)"
comprobar "busca por area sin acentos" "Raquel Guerrero" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar 'bienestar social')"
comprobar "sin resultados no rompe" "sin resultados" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar xyznoexiste)"
comprobar "listar todo incluye centralita" "91 664 75 00" "$(dotnet "$DLL" --csv datos/contactos.csv --listar)"
comprobar "salida JSON" '"nombre":"Manuel Bautista' "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Bautista --json | tr -d '\n')"
comprobar "modo interactivo (buscar y salir)" "Emilia Plaza" "$(printf '1\nEmilia Plaza\n0\n' | dotnet "$DLL" --csv datos/contactos.csv)"
[ "$fallos" -eq 0 ] && echo "TODO OK (.NET)" || { echo "FALLOS: $fallos"; exit 1; }
