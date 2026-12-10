# 📒 Móstolesko Udalaren Orri Horiak

**Móstolesko Udaleko harremanetarako datuak eta erreferentziazko pertsonak** aurkitzeko
bilatzailea (Alkatetza, 11 sailak, Herritarren Arreta 010, barrutiak, arloak eta zerbitzuak).

> 🌐 Hizkuntzak: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Urratsez urrats gida: [Español](docs/GUIA_espanol.md) · [English](docs/GUIA_english.md) ·
> [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md) · 🔁 Ispilu: [docs/MIRROR.md](docs/MIRROR.md)

## Zer dago barruan?

- 👤 **Erreferentziazko pertsonak:** **Manuel Bautista Monjón** alkatea eta 11 zinegotziak, karguarekin eta sailarekin.
- ☎️ **Telefono gakoak:** zentralita **91 664 75 00**, Herritarren Arreta **010** (Móstoles barruan) / **91 647 17 10** (kanpotik), 8:00–14:30.
- 🏛️ **Zerbitzuak eta barrutiak:** Egoitza Elektronikoa, Gardentasuna, Datuen Babesa (`dpd@ayto-mostoles.es`), Udaltzaingoa, 1–6 Barruti Batzordeak eta udal arloak.
- 🔎 **Bilaketa:** izenaren (azenturik gabe ere), karguaren, sailaren, telefonoaren edo gako-hitzaren arabera; menu interaktiboa, komando-lerroa eta JSON irteera.

Datuak webgune ofizialetik hartu dira: **[www.mostoles.es](https://www.mostoles.es/)**
(Alkatetza, Sailak eta Herritarren Arreta 010), 2026-12-10ean. Telefono zuzenik
argitaratuta ez badago, fitxak hala adierazten du eta zentralitara/010-era bideratzen
zaitu: **ez da zenbaki ezta helbide pertsonalik asmatu**. Egiaztatu datuak beti udal-webgunean.

## Bertsioak

| Plataforma | Teknologia | Nola exekutatu |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, mendekotasunik gabe) | `java -jar java/buscador.jar --buscar hacienda` |
| 🪟 **Windows** | .NET 8 (kontsola) | `PaginasAmarillasMostoles.exe --buscar hacienda` |

Bi bertsioek datu berak partekatzen dituzte (`datos/contactos.csv`, `;` bereizita) eta aukera berak.

## Erabilera azkarra

```bash
java -jar java/buscador.jar                     # menu interaktiboa
java -jar java/buscador.jar --buscar Monteserin # azenturik gabe ere bai
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "bienestar social"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Bautista --json
```

Windowsen komando berak `PaginasAmarillasMostoles.exe`-rekin (ikus `windows-dotnet\ejecutar-windows.bat`).

## Konpilatu eta probatu

```bash
./probar-todo.sh            # datuak + Java + .NET proba-bateria osoa
./java/compilar.sh          # java/buscador.jar sortzen du
python3 herramientas/validar-datos.py
```

```bat
windows-dotnet\compilar-windows.bat
windows-dotnet\probar.bat
```

## Release-a

**Releases** fitxan ZIP bat dago Java `.jar`-arekin, Windows `.exe`-arekin, datuekin eta
dokumentazioarekin. Zuk zeuk ere sor dezakezu: `./scripts/empaquetar-release.sh`.

Proiektu informatiboa, Móstolesko Udalarekin afiliazio ofizialik gabea.
Larrialdi bat baduzu, deitu **112**ra. Lizentzia: MIT (`LICENSE`).
