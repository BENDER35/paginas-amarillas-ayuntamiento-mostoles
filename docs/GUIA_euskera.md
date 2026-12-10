# 📖 Urratsez urrats gida — Móstolesko Udalaren Orri Horiak

Hasiberrientzako gida: amaieran bilatzailea Linuxen (Java) eta Windowsen (.NET)
exekutatzen, bilaketak egiten, fitxa bat irakurtzen eta CSVra zure fitxak gehitzen jakingo duzu.

**Aurkibidea:** 1. Zer da hau · 2. Baldintzak · 3. Deskonprimitu · 4. Linux (Java) ·
5. Windows (.NET) · 6. Lehen bilaketak (ariketak) · 7. Fitxa irakurtzea ·
8. Datuak gehitu/zuzendu · 9. Konpilatu eta probatu · 10. Arazo arruntak · 11. Glosarioa

## 1. Zer da hau

Móstolesko Udalaren telefono-agenda bat programa moduan: **35 fitxa** (12 erreferentziazko
pertsona: alkatea eta gobernuko 11 zinegotziak; 010 eta zentralita bezalako zerbitzuak;
6 barrutiak; udal arloak). Fitxa bakoitzak izena, kargua/arloa, telefonoa, posta
(argitaratuta badago), helbidea, webgunea, ordutegia, oharrak eta **iturri ofiziala** erakusten du.
Bi programa biki daude: **Java Linuxerako** eta **.NET Windows-erako**, biak `datos/contactos.csv` irakurtzen.

> ⚠️ Telefono zuzenik argitaratuta ez badago, fitxak hala dio («erabili zentralita/010»).
> Ez dugu zenbakirik asmatzen: fitxa zintzo batek faltsu bati irabazten dio beti.

## 2. Baldintzak

| Behar duzu | Zertarako | Egiaztatu |
|---|---|---|
| **Java 11+** | Linux bertsioa (`buscador.jar`) | `java -version` |
| **.NET 8** (runtime edo SDK) | Windows bertsioa | `dotnet --version` |
| **Python 3** (aukerakoa) | Datu-basea balioztatu | `python3 --version` |

Instalatu Java <https://adoptium.net>-tik eta .NET 8 <https://dotnet.microsoft.com/download>-tik.
Windows bertsio autocontenidoak ez du .NET behar.

## 3. Deskonprimitu

Jaitsi ZIPa **Releases** fitxatik, deskonprimitu eta `java/`, `windows-dotnet/`, `datos/` eta
`docs/` ikusiko dituzu. **Izan karpeta osoa batera:** programak `datos/contactos.csv` bere
ondoan bilatzen du; `.jar`/`.exe` bakarrik mugituz gero «datu-fitxategia ez da aurkitu»
errorea jasoko duzu (edo erabili `--csv bidea/contactos.csv`).

## 4. Linux (Java)

```bash
java -jar java/buscador.jar            # menu interaktiboa: 1 bilatu, 2 dena, 3 pertsonak, 0 irten
java -jar java/buscador.jar --ayuda    # komandoen laguntza
```

## 5. Windows (.NET)

Release ZIPetik: ireki `windows/` eta exekutatu `PaginasAmarillasMostoles.exe`
(edo egin klik bikoitza `ejecutar-windows.bat`-en). Iturritik:

```bat
cd windows-dotnet
compilar-windows.bat
ejecutar-windows.bat --buscar 010
probar.bat                    :: proba-bateria, TODO OK esan behar du
```

## 6. Lehen bilaketak (ariketak)

Linuxen aurretik `java -jar java/buscador.jar` jarri:

| Ariketa | Komandoa | Ikusi behar duzuna |
|---|---|---|
| 1. Alkatea | `--buscar Alcalde` | Manuel Bautista Monjón eta alkateordeak |
| 2. Zinegotzi bat, azenturik gabe | `--buscar Monteserin` | Gabriel Monteserín Prieto + Segurtasun arloa |
| 3. Herritarren telefonoa | `--buscar 010` | 010, 91 647 17 10, 8:00–14:30 ordutegia |
| 4. Hitz anitzeko arloa | `--buscar "bienestar social"` | Raquel Guerrero Vélez + Ongizate Soziala |
| 5. Telefonoz | `--buscar "91 664"` | 91 664 75 00 zentralita erabiltzen duten fitxa guztiak |
| 6. Dena | `--listar` | 35 fitxak |
| 7. Beste programentzat | `--buscar Bautista --json` | JSON lerro bat fitxako |

Aholkuak: azentuak eta maiuskulak ez dira axola (`MONTESERÍN` = `monteserin`); hitz
**guztiak** agertu behar dira; bilaketak izena, kargua, arloa, telefonoa, posta, helbidea, webgunea eta oharrak hartzen ditu.

## 7. Fitxa irakurtzea

```
• [P02] Gabriel Monteserín Prieto  (persona)
  Cargo/área : 1º Teniente de Alcalde - Concejalía de Seguridad, Emergencias y Medioambiente
  Teléfono   : 91 664 75 00
```

`[P02]` fitxaren kodea da (P=pertsona, S=zerbitzua, D=barrutia, A=arloa).
`91 664 75 00` soila zentralita da: deitu eta sailera/pertsonara pasatzeko eskatu.
**Fuente** datua egiaztatzeko nabigatzailean jarri beharreko orri ofiziala da.

## 8. Datuak gehitu edo zuzendu

Ireki `datos/contactos.csv` testu-editore soil batekin. Lerro bat = fitxa bat, `;` bereizita:
`id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`.
Kopiatu lerro bat, aldatu id-a (`P13`…), bete eremuak, ez erabili inoiz `;` eremu baten barruan;
helbideetako lerro-jauzietarako erabili `|`. Balioztatu `python3 herramientas/validar-datos.py` komandoarekin
(OK esan behar du), eta bilatu zure fitxa berria.

## 9. Konpilatu eta probatu

```bash
./probar-todo.sh                 # datuak + Java + .NET, TODO OK-en amaitu behar du
./java/compilar.sh               # java/buscador.jar berreraikitzen du
./scripts/empaquetar-release.sh  # release ZIPa sortzen du
```

Windowsen: `compilar-windows.bat` + `probar.bat`. Exe autocontenidoa:
`dotnet publish ... -r win-x64 --self-contained true -o publish`.

## 10. Arazo arruntak

| Arazoa | Kausa litekeena | Konponbidea |
|---|---|---|
| «java: comando no encontrado» | Java falta da | Instalatu JDK 11+ (§2) |
| «Datu-fitxategia ez da aurkitu» | `.jar`/`.exe` `datos/` gabe mugitu duzu | Mugitu karpeta osoa edo erabili `--csv` |
| `.exe`-a ez da abiatzen | .NET 8 runtime falta da | Instalatu, edo konpilatu autocontenido moduan |
| Bilaketa batek ez du ezer aurkitzen | Hitzetako bat falta da fitxan | Probatu hitz bakar batekin (abizen/arlo) |
| Datu zaharkituak | Udalak webgunea aldatu du | Editatu CSVa (§8), begiratu fitxaren iturria |

## 11. Glosarioa

- **CSV**: zutabeak `;`-z bereizitako testu-fitxategia — proiektu honen «datu-basea».
- **JAR**: exekutagarria den Java paketea (multiplataforma).
- **Zentralita**: zure deiari sailera pasatzen dion zenbaki orokorra (91 664 75 00).
- **010**: Móstolesko Udalaren herritarren informazio-telefonoa.
- **Iturria**: datu bakoitza hartu den mostoles.es orri ofiziala.

Probatu `--buscar 010` eta `--buscar Alcalde`: lanaren erdia egina duzu dagoeneko. 🙂
