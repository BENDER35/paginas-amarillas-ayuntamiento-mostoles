# 📒 Yellow Pages of the Móstoles Town Council

Search tool for **contact details and reference people at the Móstoles Town Council**
(Mayor's Office, the 11 departments, Citizen Service 010, districts, areas and services).

> 🌐 Languages: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturian](README_bable.md)
>
> 📖 Step-by-step guide: [Español](docs/GUIA_espanol.md) · [English](docs/GUIA_english.md) ·
> [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md) · 🔁 Mirror: [docs/MIRROR.md](docs/MIRROR.md)

## What's inside?

- 👤 **Reference people:** Mayor **Manuel Bautista Monjón** and the 11 councillors, with role and department.
- ☎️ **Key phones:** switchboard **91 664 75 00**, Citizen Service **010** (inside Móstoles) / **91 647 17 10** (from outside), 8:00–14:30.
- 🏛️ **Services & districts:** Electronic Office, Transparency, Data Protection (`dpd@ayto-mostoles.es`), Municipal Police, District Boards 1–6 and municipal areas.
- 🔎 **Search:** by name (accents optional), role, department, phone or keyword; interactive menu, command line and JSON output.

Data taken from the official website **[www.mostoles.es](https://www.mostoles.es/)**
(Mayor's Office, Departments and Citizen Service 010) on 2026-12-10. Where no direct
phone is published, the record says so and points to the switchboard/010: **no numbers
or personal e-mails have been invented**. Always confirm details on the council website.

## Versions

| Platform | Technology | Run it with |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, no dependencies) | `java -jar java/buscador.jar --buscar hacienda` |
| 🪟 **Windows** | .NET 8 (console) | `PaginasAmarillasMostoles.exe --buscar hacienda` |

Both share the same data (`datos/contactos.csv`, `;` separated) and the same options.

## Quick use

```bash
java -jar java/buscador.jar                     # interactive menu
java -jar java/buscador.jar --buscar Monteserin   # accent-free search works too
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "bienestar social"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Bautista --json
```

On Windows use the same commands with `PaginasAmarillasMostoles.exe`
(see `windows-dotnet\ejecutar-windows.bat`).

## Build & test

```bash
./probar-todo.sh            # data + Java + .NET full test battery
./java/compilar.sh          # builds java/buscador.jar
python3 herramientas/validar-datos.py
```

```bat
windows-dotnet\compilar-windows.bat
windows-dotnet\probar.bat
```

## Release

The **Releases** tab contains a ZIP with the Java `.jar`, the Windows `.exe`, the data
and the docs. You can also build it yourself: `./scripts/empaquetar-release.sh`.

Informational project, not officially affiliated with the Móstoles Town Council.
In an emergency call **112**. Licence: MIT (`LICENSE`).
