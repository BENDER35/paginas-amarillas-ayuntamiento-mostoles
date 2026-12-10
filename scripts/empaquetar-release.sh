#!/bin/bash
# Empaqueta el ZIP de la release: jar de Java + exe de Windows + datos + docs/4 idiomas.
# Uso: ./scripts/empaquetar-release.sh [v1.0.0]   (por defecto: v1.0.0 o la etiqueta actual)
set -eu
cd "$(dirname "$0")/.."
VERSION="${1:-v1.0.0}"
ZIP="paginas-amarillas-ayuntamiento-mostoles-${VERSION}.zip"
rm -rf paquete
mkdir -p paquete/java paquete/datos paquete/docs paquete/windows/publish paquete/windows/PaginasAmarillasMostolesWindows

./java/compilar.sh
cp java/buscador.jar paquete/java/
cp -r java/src java/compilar.sh java/probar.sh paquete/java/ 2>/dev/null || true

dotnet publish windows-dotnet/PaginasAmarillasMostolesWindows/PaginasAmarillasMostolesWindows.csproj \
  -c Release -r win-x64 --self-contained false -o paquete/windows/publish
cp windows-dotnet/PaginasAmarillasMostolesWindows/Program.cs \
   windows-dotnet/PaginasAmarillasMostolesWindows/PaginasAmarillasMostolesWindows.csproj \
   paquete/windows/PaginasAmarillasMostolesWindows/
cp windows-dotnet/*.bat paquete/windows/ 2>/dev/null || true

cp datos/contactos.csv paquete/datos/
cp README.md README_english.md README_euskera.md README_bable.md paquete/
cp docs/*.md paquete/docs/
cp LICENSE paquete/ 2>/dev/null || true

python3 -c "import shutil,sys; shutil.make_archive(sys.argv[1][:-4],'zip','paquete')" "$ZIP"
echo "OK: $ZIP ($(du -h "$ZIP" | cut -f1))"
ls -lh "$ZIP"
