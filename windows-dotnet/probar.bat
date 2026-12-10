@echo off
REM Prueba la version Windows (.NET): compila y ejecuta busquedas reales.
setlocal
cd /d "%~dp0"
dotnet build PaginasAmarillasMostolesWindows\PaginasAmarillasMostolesWindows.csproj -c Release -v q --nologo || exit /b 1
set DLL=PaginasAmarillasMostolesWindows\bin\Release\net8.0\PaginasAmarillasMostoles.dll
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar Monteserin | findstr /I "Gabriel Monteser" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar 010 | findstr "91 647 17 10" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar Alcalde | findstr "Manuel Bautista" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --listar | findstr "91 664 75 00" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar Bautista --json | findstr "Manuel Bautista" || exit /b 1
echo TODO OK (.NET Windows)
endlocal
