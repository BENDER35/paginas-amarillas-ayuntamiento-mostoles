# 📖 Guía didáctica — Páxines marielles del Conceyu de Móstoles

Guía pasu a pasu pa quien nunca programó nin usó la terminal: al final sabrás executar
el buscador en Linux (Java) y en Windows (.NET), facer busques, lleer una ficha y xuntar
les toes fiches al CSV.

**Índiz:** 1. Qué ye esto · 2. Requisitos · 3. Descomprimir · 4. Linux (Java) ·
5. Windows (.NET) · 6. Primeres busques (exercicios) · 7. Cómo lleer una ficha ·
8. Xuntar o correxir datos · 9. Compilar y probar · 10. Problemes habituales · 11. Glosariu

## 1. Qué ye esto

Una guía telefónica del Conceyu de Móstoles en forma de programa: **35 fiches**
(12 persones de referencia: l'Alcalde y les 11 conceyales de gobiernu; servicios como
el 010 y la centralina; los 6 distritos; árees municipales). Cada ficha indica nome,
cargu/área, teléfonu, correu (si ta publicáu), direición, web, horariu, notes y **la
fonte oficial** (páxina de mostoles.es d'onde salió el datu). Hai dos programes ximielgos:
**Java pa Linux** y **.NET pa Windows**, los dos lleen el mesmu ficheru `datos/contactos.csv`.

> ⚠️ Si un teléfonu directu nun ta publicáu na web municipal, la ficha dizlo
> («usar centralina/010»). Nun inventamos númberos: más vale un datu honestu qu'unu falsu.

## 2. Requisitos

| Necesites | Pa qué | Cómo sabes si lu tienes |
|---|---|---|
| **Java 11 o más** | Executar la versión Linux (`buscador.jar`) | Nuna terminal: `java -version` |
| **.NET 8** (runtime o SDK) | Executar/compilar la versión Windows | En cmd/PowerShell: `dotnet --version` |
| **Python 3** (opcional) | Validar la base de datos | `python3 --version` |

Instala Java dende <https://adoptium.net> y .NET 8 dende
<https://dotnet.microsoft.com/download>. La versión Windows autocontenida nun precisa .NET.

## 3. Descomprimir

Baxa'l ZIP de la pestaña **Releases**, descomprímilu y verás `java/`, `windows-dotnet/`,
`datos/` y `docs/`. **Mantén la carpeta xunta:** el programa busca los datos en
`datos/contactos.csv` xuntu a él; si mueves solo el `.jar`/`.exe` dirá «Nun s'atopa'l
ficheru de datos» (o usa `--csv ruta/al/contactos.csv`).

## 4. Linux (Java)

```bash
java -jar java/buscador.jar            # menú interactivu: 1 buscar, 2 llistar todo, 3 persones, 0 salir
java -jar java/buscador.jar --ayuda    # ayuda d'órdenes
```

## 5. Windows (.NET)

Dende'l ZIP de la release: entra en `windows/` y executa `PaginasAmarillasMostoles.exe`
(o doble clic en `ejecutar-windows.bat`). Dende'l códigu fonte:

```bat
cd windows-dotnet
compilar-windows.bat
ejecutar-windows.bat --buscar 010
probar.bat                    :: batería de pruebes (ten de dicir TODO OK)
```

## 6. Primeres busques (exercicios)

En Linux antepón `java -jar java/buscador.jar`:

| Exerciciu | Orde | Qué tendríes de ver |
|---|---|---|
| 1. L'Alcalde | `--buscar Alcalde` | Manuel Bautista Monjón, Alcalde (y los tenientes) |
| 2. Una conceyal, ensin tilde | `--buscar Monteserin` | Gabriel Monteserín Prieto + l'área de Seguridá |
| 3. El teléfonu ciudadanu | `--buscar 010` | 010, 91 647 17 10 y horariu 8:00–14:30 |
| 4. Por área, delles pallabres | `--buscar "bienestar social"` | Raquel Guerrero Vélez y Bienestar Social |
| 5. Por teléfonu | `--buscar "91 664"` | Toles fiches cola centralina 91 664 75 00 |
| 6. Todo | `--listar` | Les 35 entraes |
| 7. Pa otros programes | `--buscar Bautista --json` | Una llinia JSON por ficha |

Trucos: **nun importa tilde nin mayúscules** (`MONTESERÍN` = `monteserin`);
**toles pallabres tienen d'apaecer**; busca en nome, cargu, área, teléfonu, correu,
direición, web y notes a la vez.

## 7. Cómo lleer una ficha

```
• [P02] Gabriel Monteserín Prieto  (persona)
  Cargo/área : 1º Teniente de Alcalde - Conceyalía de Seguridá, Emerxencies y Medioambiente
  Teléfono   : 91 664 75 00
```

`[P02]` ye'l códigu de la ficha (P=persona, S=servicio, D=distritu, A=área). Un
`91 664 75 00` a seques ye la centralina: llama y pide que te deriven. **Fuente** ye la
páxina oficial que pues copiar nel navegador pa comprobar el datu.

## 8. Xuntar o correxir datos

Abre `datos/contactos.csv` con un editor de testu. Cada llinia ye una ficha; el
separador ye `;`: `id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`.
Copia una llinia, camuda l'`id` (p. ex. `P13`), rellena los campos, **nun uses `;`
dientro d'un campu** (usa comas) y `|` pa saltos de llinia nes direiciones. Valida con
`python3 herramientas/validar-datos.py` (ten de dicir OK) y busca la to ficha nueva.

## 9. Compilar y probar

```bash
./probar-todo.sh                 # datos + Java + .NET: tien d'acabar en TODO OK
./java/compilar.sh               # rexenera java/buscador.jar
./scripts/empaquetar-release.sh  # xenera'l ZIP de la release
```

En Windows: `compilar-windows.bat` y `probar.bat`. Pa un `.exe` autoconteníu:
`dotnet publish ... -r win-x64 --self-contained true -o publish`.

## 10. Problemes habituales

| Problema | Causa probable | Solución |
|---|---|---|
| «java: comandu nun atopáu» | Falta Java | Instala un JDK 11+ (§2) |
| «Nun s'atopa'l ficheru de datos» | Moviste el `.jar`/`.exe` ensin `datos/` | Mueve la carpeta entera o usa `--csv` |
| El `.exe` nun abre | Falta'l runtime .NET 8 | Instálalu, o recompila con `--self-contained true` |
| Una busca nun atopó nada | Una de delles pallabres nun apaez na ficha | Prueba con una sola pallabra (apellíu/área) |
| Datos desactualizaos | El conceyu camudó la web | Edita'l CSV (§8) y comprueba la fonte de la ficha |

## 11. Glosariu

- **CSV**: testu con columnes separaes por `;`. Ye la «base de datos» d'esti proyeutu.
- **JAR**: paquete Java executable (multiplataforma).
- **Centralina**: el númberu xeneral (91 664 75 00) que deriva la llamada.
- **010**: teléfonu d'información y atención ciudadana del Conceyu de Móstoles.
- **Fonte**: páxina oficial de mostoles.es d'onde se tomó cada datu.

Prueba `--buscar 010` y `--buscar Alcalde`: ya fixisti media parte del trabayu. 🙂
