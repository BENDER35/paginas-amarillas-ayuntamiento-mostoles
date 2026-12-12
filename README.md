# 📒 Páginas Amarillas del Ayuntamiento de Móstoles

Buscador de **datos de contacto y personas de referencia del Ayuntamiento de Móstoles**
(Alcaldía, las 11 concejalías, Atención Ciudadana 010, distritos, áreas y servicios).

> 🌐 Idiomas / Languages / Hizkuntzak / Llingües: [Español](README.md) ·
> [English](README_english.md) · [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Guía didáctica paso a paso: [Español](docs/GUIA_espanol.md) ·
> [English](docs/GUIA_english.md) · [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md)
>
> 🔁 Espejo GitHub ↔ GitLab: ver [docs/MIRROR.md](docs/MIRROR.md)

## ¿Qué incluye?

| Contenido | Detalle |
|---|---|
| 👤 **Personas de referencia** | Alcalde **Manuel Bautista Monjón** y los/las 11 concejales/as (Monteserín, Rodríguez de Rivera, García González, Gómez Hidalgo, Molina de Miguel, Manjavacas, Álvarez de la Puente, Bastarreche, Soler, Guerrero y Plaza), con su cargo y concejalía |
| ☎️ **Teléfonos clave** | Centralita **91 664 75 00**, Atención Ciudadana **010** (desde Móstoles) / **91 647 17 10** (desde fuera), horario 8:00–14:30 |
| 🏛️ **Servicios y distritos** | Sede Electrónica, Transparencia, Protección de Datos (`dpd@ayto-mostoles.es`), Policía Municipal, Juntas de Distrito 1–6 y áreas municipales |
| 🔎 **Búsqueda** | Por nombre (con o sin tildes), cargo, concejalía, teléfono o palabra clave; modo interactivo y por comandos; salida JSON |

Datos consultados en la web oficial **[www.mostoles.es](https://www.mostoles.es/)**
(Alcaldía, Concejalías y Atención telefónica 010) el 10-12-2026. Cuando un teléfono
directo no está publicado, la ficha lo indica y remite a la centralita/010: **no se
han inventado números ni correos personales**. Confirma siempre los datos en la web
municipal antes de usarlos en un trámite.

## Versiones

| Plataforma | Tecnología | Cómo se ejecuta |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, sin dependencias) | `java -jar java/buscador.jar --buscar hacienda` |
| 🪟 **Windows** | .NET 8 (consola) | `PaginasAmarillasMostoles.exe --buscar hacienda` |

Ambas versiones comparten los mismos datos (`datos/contactos.csv`, separador `;`) y
las mismas opciones. Se pueden probar también en el otro sistema (Java es
multiplataforma y el proyecto .NET compila en Linux).

## Uso rápido

```bash
# Sin argumentos: menú interactivo (buscar / listar todo / personas / salir)
java -jar java/buscador.jar

# Búsquedas directas (sin tilde también funciona: «monteserin»)
java -jar java/buscador.jar --buscar Monteserin
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "bienestar social"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Bautista --json
java -jar java/buscador.jar --csv datos/contactos.csv --listar   # otro archivo de datos
```

En Windows, los mismos comandos con `PaginasAmarillasMostoles.exe`
(ver `windows-dotnet\ejecutar-windows.bat`).

## Compilar y probar

```bash
./probar-todo.sh          # datos + Java + .NET (toda la batería)
./java/compilar.sh        # genera java/buscador.jar
./windows-dotnet/probar.sh
python3 herramientas/validar-datos.py
```

Windows (PowerShell/cmd):

```bat
windows-dotnet\compilar-windows.bat   :: publica publish\PaginasAmarillasMostoles.exe
windows-dotnet\probar.bat             :: batería de pruebas .NET
windows-dotnet\ejecutar-windows.bat --buscar 010
```

## Estructura

```
datos/contactos.csv                 ← base de datos (35 entradas, fuente oficial citada en cada fila)
java/src/PaginasAmarillasMostoles.java · java/compilar.sh · java/probar.sh
windows-dotnet/PaginasAmarillasMostolesWindows/Program.cs (+ .csproj)
windows-dotnet/*.bat                ← compilar / probar / ejecutar en Windows
herramientas/validar-datos.py       ← validación de la base de datos
probar-todo.sh · scripts/           ← batería completa, empaquetado y espejo
docs/GUIA_*.md · docs/MIRROR.md     ← guía didáctica (4 idiomas) y espejo bidireccional
.github/workflows/ · .gitlab-ci.yml ← CI y espejo automático GitHub ↔ GitLab
```

## Descarga (release)

La pestaña **Releases** incluye un ZIP con el `.jar` de Java, el `.exe` de Windows,
los datos y la documentación. También puedes empaquetarlo tú:

```bash
./scripts/empaquetar-release.sh   # genera paginas-amarillas-ayuntamiento-mostoles-v1.0.0.zip
```

## Aviso

Proyecto informativo sin afiliación oficial con el Ayuntamiento de Móstoles.
Las personas y teléfonos corresponden al gobierno municipal publicado en
mostoles.es (Plan de Gobierno 2023/2027); pueden cambiar: ante la duda, llama al
**010** o entra en [www.mostoles.es](https://www.mostoles.es/). En una emergencia,
llama al **112**.

## Licencia

MIT — ver `LICENSE`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`probar-todo.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-ayuntamiento-mostoles.cmd` / `windows/paginas-amarillas-ayuntamiento-mostoles.ps1`, o el proyecto .NET: `windows-dotnet/PaginasAmarillasMostolesWindows/PaginasAmarillasMostolesWindows.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-mostoles.ps1 --list` · `windows\paginas-amarillas-ayuntamiento-mostoles.cmd` |
| Android (APK) | `android/paginas-amarillas-ayuntamiento-mostoles.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-ayuntamiento-mostoles.sh` | `bash termux/paginas-amarillas-ayuntamiento-mostoles.sh --install` · `bash termux/paginas-amarillas-ayuntamiento-mostoles.sh --list` · `bash termux/paginas-amarillas-ayuntamiento-mostoles.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-mostoles · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-mostoles
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
