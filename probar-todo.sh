#!/bin/bash
# Batería completa: datos + Java (Linux) + .NET (Windows, compilable en Linux).
set -eu
cd "$(dirname "$0")"
chmod +x java/compilar.sh java/probar.sh windows-dotnet/probar.sh herramientas/validar-datos.py scripts/*.sh 2>/dev/null || true
echo "===== 1/3 Datos ====="
python3 herramientas/validar-datos.py
echo "===== 2/3 Java (Linux) ====="
./java/probar.sh
echo "===== 3/3 .NET (Windows) ====="
./windows-dotnet/probar.sh
echo "===== TODO OK ====="
