@echo off
REM Compila la version Windows (.NET 8) y publica el .exe junto a datos\contactos.csv
setlocal
cd /d "%~dp0"
dotnet publish PaginasAmarillasMostolesWindows\PaginasAmarillasMostolesWindows.csproj -c Release -r win-x64 --self-contained false -o publish
if errorlevel 1 exit /b 1
if not exist publish\datos mkdir publish\datos
copy /Y "..\datos\contactos.csv" "publish\datos\contactos.csv" >nul
echo OK: windows-dotnet\publish\PaginasAmarillasMostoles.exe
endlocal
