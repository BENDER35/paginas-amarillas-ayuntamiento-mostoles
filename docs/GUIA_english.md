# 📖 Step-by-step guide — Yellow Pages of the Móstoles Town Council

A beginner-friendly guide: by the end you will run the search tool on Linux (Java) and
Windows (.NET), perform searches, read a record and add your own entries to the CSV.

**Contents:** 1. What is this · 2. Requirements · 3. Unzip · 4. Linux (Java) ·
5. Windows (.NET) · 6. First searches (exercises) · 7. Reading a record ·
8. Adding/fixing data · 9. Build & test · 10. Troubleshooting · 11. Glossary

## 1. What is this

A phone-book style program for the Móstoles Town Council with **35 records**
(12 reference people: the Mayor and the 11 government councillors; services such as
010 and the switchboard; the 6 districts; municipal areas). Each record shows name,
role/area, phone, e-mail (if published), address, website, opening hours, notes and
**the official source** (the mostoles.es page the data came from). There are twin
programs: **Java for Linux** and **.NET for Windows**, both reading `datos/contactos.csv`.

> ⚠️ If no direct phone is published, the record says so ("use switchboard/010").
> We never invent numbers — an honest record beats a false one.

## 2. Requirements

| You need | Why | Check with |
|---|---|---|
| **Java 11+** | Run the Linux version (`buscador.jar`) | `java -version` |
| **.NET 8** (runtime or SDK) | Run/build the Windows version | `dotnet --version` |
| **Python 3** (optional) | Validate the database | `python3 --version` |

Install Java from <https://adoptium.net> and .NET 8 from
<https://dotnet.microsoft.com/download>. A self-contained Windows build needs no .NET.

## 3. Unzip

Download the ZIP from the **Releases** tab, extract it, and you will see `java/`,
`windows-dotnet/`, `datos/` and `docs/`. **Keep the folder together:** the program
looks for `datos/contactos.csv` next to it; moving only the `.jar`/`.exe` will cause
"data file not found" (or use `--csv path/to/contactos.csv`).

## 4. Linux (Java)

```bash
java -jar java/buscador.jar            # interactive menu: 1 search, 2 list all, 3 people, 0 exit
java -jar java/buscador.jar --ayuda    # command help
```

## 5. Windows (.NET)

From the release ZIP: open `windows/` and run `PaginasAmarillasMostoles.exe`
(or double-click `ejecutar-windows.bat`). From source:

```bat
cd windows-dotnet
compilar-windows.bat
ejecutar-windows.bat --buscar 010
probar.bat                    :: test battery, should print TODO OK
```

## 6. First searches (exercises)

On Linux prefix with `java -jar java/buscador.jar`:

| Exercise | Command | You should see |
|---|---|---|
| 1. The Mayor | `--buscar Alcalde` | Manuel Bautista Monjón and the deputy mayors |
| 2. A councillor, no accent | `--buscar Monteserin` | Gabriel Monteserín Prieto + Security area |
| 3. Citizen phone | `--buscar 010` | 010, 91 647 17 10, hours 8:00–14:30 |
| 4. Multi-word area | `--buscar "bienestar social"` | Raquel Guerrero Vélez + Social Welfare area |
| 5. By phone | `--buscar "91 664"` | Every record using the 91 664 75 00 switchboard |
| 6. Everything | `--listar` | All 35 records |
| 7. For other programs | `--buscar Bautista --json` | One JSON line per record |

Tips: accents and case do not matter (`MONTESERÍN` = `monteserin`); **all** words must
appear; search covers name, role, area, phone, e-mail, address, website and notes.

## 7. Reading a record

```
• [P02] Gabriel Monteserín Prieto  (persona)
  Cargo/área : 1º Teniente de Alcalde - Concejalía de Seguridad, Emergencias y Medioambiente
  Teléfono   : 91 664 75 00
  ...
```

`[P02]` is the record code (P=person, S=service, D=district, A=area). A plain
`91 664 75 00` means the switchboard: call and ask to be transferred. **Fuente** is the
official page to copy into your browser to verify the data.

## 8. Adding or fixing data

Open `datos/contactos.csv` in a plain text editor. One line = one record, `;` separated:
`id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`.
Copy a line, change the id (`P13`…), fill the fields, never use `;` inside a field,
use `|` for line breaks in addresses. Validate with `python3 herramientas/validar-datos.py`
(it must print OK), then search for your new record.

## 9. Build & test

```bash
./probar-todo.sh                 # data + Java + .NET, must end with TODO OK
./java/compilar.sh               # rebuilds java/buscador.jar
./scripts/empaquetar-release.sh  # builds the release ZIP
```

Windows: `compilar-windows.bat` + `probar.bat`. Self-contained exe (no .NET needed):
`dotnet publish ... -r win-x64 --self-contained true -o publish`.

## 10. Troubleshooting

| Problem | Likely cause | Fix |
|---|---|---|
| "java: command not found" | Java missing | Install JDK 11+ (§2) |
| "data file not found" | Moved `.jar`/`.exe` without `datos/` | Move the whole folder or use `--csv` |
| The `.exe` does not start | .NET 8 runtime missing | Install it or rebuild self-contained |
| A search finds nothing | One of several words is absent | Try a single word (surname/area) |
| Outdated data | Council changed its website | Edit the CSV (§8), check the record's source |

## 11. Glossary

- **CSV**: text file whose columns are separated by `;` — this project's "database".
- **JAR**: executable Java package (cross-platform).
- **Switchboard**: the general number (91 664 75 00) that transfers your call.
- **010**: Móstoles Town Council citizen information phone.
- **Source**: the official mostoles.es page each datum came from.

Try `--buscar 010` and `--buscar Alcalde`: you have done half the work already. 🙂
