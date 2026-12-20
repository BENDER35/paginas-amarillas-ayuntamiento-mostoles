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

---

## Aviso legal

- **Carácter no oficial:** Este proyecto es una iniciativa ciudadana e informativa, sin vinculación con la administración, organismo o empresa cuyos datos se recopilan. No es un canal oficial de atención ni de tramitación.
- **Veracidad y actualización:** Los datos proceden de fuentes públicas y oficiales cuando así se indica, pero pueden contener errores o quedar desactualizados sin previo aviso. Verifica siempre la información en la fuente oficial antes de cualquier uso oficial o relevante.
- **Datos personales:** Solo se incluyen datos de contacto públicos (cargos, teléfonos de centralita/servicios y webs institucionales). Si eres una persona afectada y quieres solicitar la corrección, actualización o eliminación de tus datos, abre un *issue* en este repositorio o contacta con la persona titular del proyecto. El tratamiento se realiza conforme al Reglamento (UE) 2016/679 (RGPD) y la Ley Orgánica 3/2018 (LOPDGDD).
- **Propiedad intelectual y reutilización:** El código se distribuye bajo la licencia indicada en `LICENSE`, si existe. Los datos y contenidos de terceros pertenecen a sus respectivos titulares y deben reutilizarse respetando las condiciones publicadas por cada fuente (por ejemplo, términos de *open data* o licencia ODbL cuando proceda).
- **Responsabilidad:** La persona autora no responde del uso que se haga de la información ni de los daños derivados de decisiones tomadas basándose en ella, ni de los contenidos de los sitios enlazados. El uso de este proyecto implica aceptar este aviso.
- **Emergencias y envío de currículums:** No utilices los teléfonos, correos electrónicos ni direcciones de este directorio para casos de emergencia ni para enviar tu currículum al departamento de recursos humanos de ningún organismo o empresa. En caso de emergencia llama al 112 o contacta directamente con el servicio oficial correspondiente, y para enviar tu currículum utiliza únicamente los canales oficiales de empleo de cada organismo o empresa. Este proyecto es solo un directorio informativo y no es un canal oficial de atención, tramitación ni selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Búsqueda por correo y LinkedIn (v1.1.0, 2026-12-13)

Todas las bases de datos de esta serie aceptan búsqueda por correo electrónico y por cuenta de LinkedIn. Herramienta común sin dependencias:

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` indica el estado de cada correo (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contiene la página corporativa verificada cuando existe. Detalle por repositorio: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.

---

## Versión para Linux de bajos recursos / equipos antiguos (release aparte)

Se publica una release separada **`v2026.12.20-lowres`** pensada para equipos con pocos recursos o hardware antiguo.

### Qué incluye (cuando aplica)
- `*-lowres-linux-x86_64.zip` / `.tar.gz`: paquete portable para Linux (incluye scripts `.py`/`.sh`, `.jar` Java si existe, y datos). Funciona en PCs antiguos con Linux 32/64-bit y pocos recursos.
- `*_lowres_amd64.deb`: paquete Debian/Ubuntu (amd64) que instala el contenido en `/opt/<app>/` y un lanzador en `/usr/local/bin/`.
- Para repos con Java: se incluye JAR ejecutable (`java -jar ...`) compatible con JRE 8+ (apto para equipos antiguos).
- Para repos con Python: script ejecutable con Python 3 (sin dependencias pesadas).
- Para repos con .NET: se incluye código fuente y se recomienda la build framework-dependent para bajo consumo; binarios self-contained solo en arquitecturas soportadas.

### Recomendaciones para equipos antiguos / bajos recursos
- Linux: usar el `.deb` o el `.tar.gz` portable. Preferir el JAR/script (mínimo consumo de RAM).
- Windows antiguo: usar el `.jar` con JRE 8+ o el `.exe` si se incluye.
- Evitar ejecutar varias búsquedas en paralelo; usar `--help` para opciones de límite.
- No requiere GPU ni servicios en segundo plano.
