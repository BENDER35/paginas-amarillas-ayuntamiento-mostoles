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

---

## Legal notice

- **Unofficial nature:** This is a citizen, information-only initiative, with no affiliation to the administration, body or company whose data are collected here. It is not an official service or processing channel.
- **Accuracy and updates:** The data come from public, official sources where stated, but may contain errors or become outdated without prior notice. Always verify the information at the official source before any official or relevant use.
- **Personal data:** Only public contact data are included (public offices, switchboard/service phone numbers and institutional websites). If you are an affected person and wish to request correction, updating or deletion of your data, please open an issue in this repository or contact the project owner. Processing complies with Regulation (EU) 2016/679 (GDPR) and Spanish Organic Law 3/2018 (LOPDGDD).
- **Intellectual property and reuse:** The code is distributed under the licence stated in `LICENSE`, if any. Third-party data and content belong to their respective owners and must be reused in accordance with the terms published by each source (for example, open data terms or the ODbL licence where applicable).
- **Liability:** The author is not liable for how the information is used, for damage arising from decisions based on it, or for the content of linked sites. Using this project implies acceptance of this notice.
- **Emergencies and submitting CVs:** Do not use the phone numbers, email addresses or postal addresses in this directory for emergencies or to send your CV to the human resources department of any body or company listed here. In an emergency call 112 or contact the relevant official service directly, and to submit your CV use only the official employment channels of each body or company. This project is only an information directory and is not an official channel for assistance, processing or staff recruitment.

<!-- email-linkedin-v1.1.0 -->
## Search by email and LinkedIn (v1.1.0, 2026-12-13)

Every database in this series supports searching by email address and by LinkedIn account. Common dependency-free tool:

```bash
python3 buscar_contactos.py --email text
python3 buscar_contactos.py --linkedin company
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

The `email_verificacion` column shows each email's status (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) and the `linkedin` column holds the verified corporate page when one exists. Per-repository detail: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
