# 📖 Guía didáctica — Páginas Amarillas del Ayuntamiento de Móstoles

Guía paso a paso, pensada para quien nunca ha programado o nunca ha usado la terminal.
Al terminar sabrás ejecutar el buscador en Linux (Java) y en Windows (.NET), hacer
búsquedas, entender los datos y añadir tus propias fichas al CSV.

**Índice:** 1. Qué es esto · 2. Requisitos · 3. Descomprimir · 4. Linux (Java) ·
5. Windows (.NET) · 6. Primeras búsquedas (ejercicios) · 7. Cómo leer una ficha ·
8. Añadir o corregir datos · 9. Compilar y probar · 10. Problemas habituales · 11. Glosario

---

## 1. Qué es esto

Es una «agenda telefónica» del Ayuntamiento de Móstoles en formato programa:

- Contiene **35 fichas** (12 personas de referencia: el Alcalde y los 11 concejales de
  gobierno; servicios como el 010 y la centralita; los 6 distritos; y áreas municipales).
- Cada ficha indica nombre, cargo/área, teléfono, correo (si está publicado), dirección,
  web, horario, notas y **la fuente oficial** (página de mostoles.es de donde salió el dato).
- Hay dos programas gemelos: uno en **Java para Linux** y otro en **.NET para Windows**.
  Los dos leen el mismo archivo de datos `datos/contactos.csv`.

> ⚠️ Si un teléfono directo no está publicado en la web municipal, la ficha lo dice
> («usar centralita/010»). No inventamos números: es mejor un dato honesto que uno falso.

## 2. Requisitos

| Necesitas | Para qué | Cómo saber si lo tienes |
|---|---|---|
| **Java 11 o superior** | Ejecutar la versión Linux (`buscador.jar`) | En una terminal: `java -version` |
| **.NET 8** (runtime o SDK) | Ejecutar/compilar la versión Windows | En cmd/PowerShell: `dotnet --version` |
| **Python 3** (opcional) | Validar la base de datos | `python3 --version` |

Sin Java/.NET el programa no arranca: es como intentar abrir un PDF sin lector.
Si no los tienes, instálalos desde <https://adoptium.net> (Java) o
<https://dotnet.microsoft.com/download> (.NET 8). La release ZIP de Windows compilada
con `--self-contained false` necesita el runtime .NET 8; puedes recompilarla como
autocontenida (ver §9) para no necesitarlo.

## 3. Descomprimir

1. Descarga el ZIP de la pestaña **Releases** (o usa el proyecto tal cual).
2. Haz clic derecho → *Extraer aquí* (o `unzip paginas-amarillas-ayuntamiento-mostoles-v1.0.0.zip`).
3. Entrarás en una carpeta con `java/`, `windows-dotnet/`, `datos/`, `docs/` y esta guía.

**Importante:** el programa busca sus datos en la carpeta `datos/` junto a él.
No muevas el `.jar`/`.exe` solo a otra carpeta sin su `datos/contactos.csv`,
o te dirá «No se encuentra el archivo de datos». Si mueves todo junto, funciona.

## 4. Linux (Java)

Abre una terminal dentro de la carpeta del proyecto (botón derecho → *Abrir terminal aquí*):

```bash
java -jar java/buscador.jar            # menú interactivo
java -jar java/buscador.jar --ayuda    # ayuda de comandos
```

En el menú interactivo elige `1` para buscar, `2` para listar todo,
`3` para ver solo las personas de referencia y `0` para salir.

## 5. Windows (.NET)

1. Si tienes el ZIP de la release: entra en `windows/` y ejecuta `PaginasAmarillasMostoles.exe`.
   - Formato rápido: doble clic en `ejecutar-windows.bat` (compila si hace falta y abre el programa).
2. Desde el código fuente (con el SDK de .NET instalado):

```bat
cd windows-dotnet
compilar-windows.bat          :: genera publish\PaginasAmarillasMostoles.exe + datos
ejecutar-windows.bat --buscar 010
probar.bat                    :: batería de pruebas (debe decir TODO OK)
```

En la terminal de Windows cualquier orden de este proyecto funciona igual:
`PaginasAmarillasMostoles.exe --listar`, `--buscar hacienda`, `--buscar Bautista --json`…

## 6. Primeras búsquedas (ejercicios)

Prueba estas órdenes y observa el resultado (en Linux antepon `java -jar java/buscador.jar`):

| Ejercicio | Orden | Qué deberías ver |
|---|---|---|
| 1. El Alcalde | `--buscar Alcalde` | Manuel Bautista Monjón, Alcalde (y los tenientes de alcalde) |
| 2. Un concejal, sin tilde | `--buscar Monteserin` | Gabriel Monteserín Prieto + el área de Seguridad |
| 3. El teléfono ciudadano | `--buscar 010` | 010, 91 647 17 10 y el horario 8:00–14:30 |
| 4. Por área, varias palabras | `--buscar "bienestar social"` | Raquel Guerrero Vélez y el área de Bienestar Social |
| 5. Por teléfono | `--buscar "91 664"` | Todas las fichas con la centralita 91 664 75 00 |
| 6. Todo | `--listar` | Las 35 entradas |
| 7. Para otros programas | `--buscar Bautista --json` | Una línea JSON con los campos de la ficha |

Trucos de búsqueda:

- **No importa el acento ni las mayúsculas:** `MONTESERÍN`, `monteserin` y `Monteserin` encuentran lo mismo.
- **Todas las palabras deben aparecer:** «bienestar social» exige ambas; «bienestar xyz» no devuelve nada.
- Busca en nombre, cargo, área, teléfono, correo, dirección, web y notas a la vez.

## 7. Cómo leer una ficha

```
• [P02] Gabriel Monteserín Prieto  (persona)
  Cargo/área : 1º Teniente de Alcalde - Concejalía de Seguridad, Emergencias y Medioambiente
  Teléfono   : 91 664 75 00
  Dirección  : Plaza de España, 28934 Móstoles (Madrid)
  Web        : https://www.mostoles.es/es/ayuntamiento/concejalias/concejalia-seguridad-emergencias-medioambiente
  Notas      : Partido Popular. Sin teléfono directo publicado… usar centralita/010…
  Fuente     : https://www.mostoles.es/es/ayuntamiento/concejalias
```

- `[P02]` es el **código** de la ficha (P=persona, S=servicio, D=distrito, A=área).
- **Teléfono**: si dice `91 664 75 00` a secas, es la centralita: llama y pide que te
  deriven a esa concejalía/persona. El **010** es el teléfono de información ciudadana.
- **Fuente**: copia esa dirección en el navegador para comprobar el dato actualizado.

## 8. Añadir o corregir datos

1. Abre `datos/contactos.csv` con un editor de texto (no con Excel a secas: puede
   cambiar el formato). Cada línea es una ficha; el separador es `;`.
2. Copia una línea existente, cambia el `id` (p. ej. `P13`) y rellena los campos:
   `id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`
   - `tipo`: `persona`, `servicio` o `distrito`.
   - Si una dirección ocupa dos líneas, sepáralas con `|` (el programa lo mostrará como `, `).
   - **No uses `;` dentro de un campo**: usa comas.
3. Guarda y valida: `python3 herramientas/validar-datos.py` debe decir «OK».
4. Vuelve a buscar: `--buscar tu-apellido` debería encontrar la ficha nueva.

## 9. Compilar y probar

```bash
./probar-todo.sh                 # datos + Java + .NET: debe terminar en TODO OK
./java/compilar.sh               # regenera java/buscador.jar
./scripts/empaquetar-release.sh  # genera el ZIP de la release
```

En Windows: `windows-dotnet\compilar-windows.bat` y `probar.bat`.
Para un `.exe` que no necesite .NET instalado (autocontenido):

```bat
dotnet publish windows-dotnet\PaginasAmarillasMostolesWindows\...\*.csproj -c Release -r win-x64 --self-contained true -o publish
```

## 10. Problemas habituales

| Problema | Causa probable | Solución |
|---|---|---|
| «java: comando no encontrado» | Falta Java | Instala un JDK 11+ (ver §2) |
| «No se encuentra el archivo de datos» | Moviste el `.jar`/`.exe` sin `datos/` | Mueve la carpeta entera o usa `--csv ruta/al/contactos.csv` |
| El `.exe` no abre | Falta el runtime .NET 8 | Instálalo, o recompila con `--self-contained true` |
| Una búsqueda no encuentra nada | Has escrito dos palabras y solo aparece una en la ficha | Prueba con una sola palabra (apellido o area) |
| Datos desactualizados | El ayuntamiento cambió la web | Edita el CSV (§8) y comprueba la fuente de la ficha |

## 11. Glosario

- **CSV**: texto con columnas separadas por `;`. Es la «base de datos» de este proyecto.
- **JAR**: paquete Java ejecutable (como un .exe, pero multiplataforma).
- **Centralita**: el número general (91 664 75 00) que deriva tu llamada al departamento.
- **010**: teléfono de información y atención ciudadana del Ayuntamiento de Móstoles.
- **Fuente**: página oficial de mostoles.es de donde se tomó cada dato; úsala para verificar.

¿Preguntas? Revisa el `README.md` completo y los ejercicios de arriba: con
`--buscar 010` y `--buscar Alcalde` ya has hecho la mitad del trabajo. 🙂
