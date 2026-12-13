# 📒 Páxines marielles del Conceyu de Móstoles

Buscador de **datos de contautu y persones de referencia del Conceyu de Móstoles**
(Alcaldía, les 11 conceyalíes, Atención Ciudadana 010, distritos, árees y servicios).

> 🌐 Llingües: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Guía didáctica pasu a pasu: [Español](docs/GUIA_espanol.md) · [English](docs/GUIA_english.md) ·
> [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md) · 🔁 Espeyu: [docs/MIRROR.md](docs/MIRROR.md)

## Qué hai dientro?

- 👤 **Persones de referencia:** l'alcalde **Manuel Bautista Monjón** y les 11 conceyales, col so cargu y conceyalía.
- ☎️ **Teléfonos clave:** centralina **91 664 75 00**, Atención Ciudadana **010** (dende Móstoles) / **91 647 17 10** (dende fuera), 8:00–14:30.
- 🏛️ **Servicios y distritos:** Sede Electrónica, Tresparencia, Protección de Datos (`dpd@ayto-mostoles.es`), Policía Municipal, Xuntes de Distritu 1–6 y árees municipales.
- 🔎 **Busca:** por nome (tamién ensin tildes), cargu, conceyalía, teléfonu o pallabra clave; menú interactivu, llinia de comandos y salida JSON.

Los datos sacáronse de la web oficial **[www.mostoles.es](https://www.mostoles.es/)**
(Alcaldía, Conceyalíes y Atención telefónica 010) el 10-12-2026. Cuando nun hai
teléfonu directu publicáu, la ficha dizlo y remite a la centralina/010: **nun
s'inventaron númberos nin correos personales**. Confirmá siempre los datos na web municipal.

## Versiones

| Plataforma | Teunoloxía | Cómo executalu |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, ensin dependencies) | `java -jar java/buscador.jar --buscar hacienda` |
| 🪟 **Windows** | .NET 8 (consola) | `PaginasAmarillasMostoles.exe --buscar hacienda` |

Dambes versiones comparten los mesmos datos (`datos/contactos.csv`, `;` como separador) y les mesmes opciones.

## Usu rápidu

```bash
java -jar java/buscador.jar                     # menú interactivu
java -jar java/buscador.jar --buscar Monteserin # tamién val ensin tildes
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "bienestar social"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Bautista --json
```

En Windows, les mesmes órdenes con `PaginasAmarillasMostoles.exe`
(ver `windows-dotnet\ejecutar-windows.bat`).

## Compilar y probar

```bash
./probar-todo.sh            # datos + Java + .NET batería completa
./java/compilar.sh          # xenera java/buscador.jar
python3 herramientas/validar-datos.py
```

```bat
windows-dotnet\compilar-windows.bat
windows-dotnet\probar.bat
```

## Release

Na pestaña **Releases** hai un ZIP col `.jar` de Java, el `.exe` de Windows, los datos
y la documentación. Tamién pues facelu tu: `./scripts/empaquetar-release.sh`.

Proyeutu informativu, ensin afiliación oficial col Conceyu de Móstoles.
Nuna emerxencia llama al **112**. Llicencia: MIT (`LICENSE`).

---

## Avisu llegal

- **Carácter non oficial:** Esti proyeutu ye una iniciativa ciudadana ya informativa, ensin vinculación cola alministración, organismu o empresa de la que se recueyen los datos. Nun ye un canal oficial d'atención nin de tramitación.
- **Veracidá y actualización:** Los datos vienen de fontes públiques y oficiales cuando asina s'indica, pero pueden contener fallos o quedar desactualizaos ensin preavisu. Verifica siempre la información na fonte oficial enantes de cualquier usu oficial o relevante.
- **Datos personales:** Solo s'inclúin datos de contautu públicos (cargos, teléfonos de centralina/servicios y webs institucionales). Si yes una persona afeutada y quies solicitar la correición, actualización o eliminación de los tos datos, abre un *issue* nesti repositoriu o contauta cola persona titular del proyeutu. El tratamientu realízase conforme al Reglamentu (UE) 2016/679 (RGPD) y la Llei Orgánica 3/2018 (LOPDGDD).
- **Propiedá intelectual y reutilización:** El códigu distribúise baxo la llicencia indicada en `LICENSE`, si esiste. Los datos y conteníos de terceros pertenecen a los sos correspondientes titulares y tienen que reutilizase respetando les condiciones publicaes por cada fonte (por exemplu, términos d'*open data* o llicencia ODbL cuando proceda).
- **Responsabilidá:** La persona autora nun responde del usu que se faiga de la información nin de los daños derivaos de decisiones tomaes basándose nella, nin de los conteníos de los sitios enllazaos. L'usu d'esti proyeutu implica aceptar esti avisu.
- **Emerxencies y unviu de currículums:** Nun uses los teléfonos, correos electrónicos nin direiciones d'esti direutoriu pa casos d'emerxencia nin pa unviar el tos currículum al departamentu de recursos humanos de nengún organismu nin empresa. Nuna emerxencia llama al 112 o contauta direutamente col serviciu oficial correspondiente, y pa unviar el tos currículum usa namái los canales oficiales d'emplegu de cada organismu o empresa. Esti proyeutu ye namái un direutoriu informativu y nun ye un canal oficial d'atención, tramitación nin selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Busca por corréu electrónicu y LinkedIn (v1.1.0, 2026-12-13)

Toles les bases de datos d'esta serie acepten busca por corréu electrónicu y por cuenta de LinkedIn. Ferramienta común ensin dependencies:

```bash
python3 buscar_contactos.py --email testu
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` amuesa l'estáu de cada corréu (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contién la páxina corporativa verificada cuando esiste. Detalle por repositoriu: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
