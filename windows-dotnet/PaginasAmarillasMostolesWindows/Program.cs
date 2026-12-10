using System.Globalization;
using System.Text;
using System.Text.RegularExpressions;

// Páginas Amarillas del Ayuntamiento de Móstoles — versión Windows (.NET).
// Buscador de datos de contacto y personas de referencia.
// Uso:
//   PaginasAmarillasMostoles.exe                  (modo interactivo)
//   PaginasAmarillasMostoles.exe --listar
//   PaginasAmarillasMostoles.exe --buscar hacienda
//   PaginasAmarillasMostoles.exe --buscar "91 664" --json
//   PaginasAmarillasMostoles.exe --csv datos\contactos.csv --listar

Console.OutputEncoding = Encoding.UTF8;
const string Programa = "Páginas Amarillas del Ayuntamiento de Móstoles";

string? csv = null, consulta = null;
bool listar = false, json = false;
for (int i = 0; i < args.Length; i++)
{
    switch (args[i])
    {
        case "--ayuda": case "-h": case "--help": case "ayuda": Ayuda(); return 0;
        case "--listar": case "--all": case "listar": listar = true; break;
        case "--json": json = true; break;
        case "--csv": if (i + 1 < args.Length) csv = args[++i]; break;
        case "--buscar": case "buscar": if (i + 1 < args.Length) consulta = args[++i]; break;
        default: consulta = consulta == null ? args[i] : consulta + " " + args[i]; break;
    }
}

var ruta = BuscarCsv(csv);
if (!File.Exists(ruta))
{
    Console.Error.WriteLine($"No se encuentra el archivo de datos: {Path.GetFullPath(ruta)}");
    Console.Error.WriteLine("Busca en datos\\contactos.csv o indica --csv <ruta>");
    return 2;
}
var datos = Cargar(ruta);

if (json)
{
    var res = consulta != null ? Buscar(datos, consulta) : datos;
    Console.WriteLine("[");
    for (int i = 0; i < res.Count; i++) Console.WriteLine(res[i].AJson() + (i < res.Count - 1 ? "," : ""));
    Console.WriteLine("]");
    return 0;
}
if (listar)
{
    Console.WriteLine($"=== {Programa} — todas las entradas ({datos.Count}) ===");
    foreach (var c in datos) c.Imprimir();
    return 0;
}
if (consulta != null) { Mostrar(Buscar(datos, consulta), consulta); return 0; }

// Modo interactivo
Console.WriteLine($"=== {Programa} ===");
Console.WriteLine($"Datos: {ruta} ({datos.Count} entradas) · Fuente oficial: https://www.mostoles.es/");
while (true)
{
    Console.WriteLine("\n1) Buscar   2) Listar todo   3) Listar personas de referencia   0) Salir");
    Console.Write("Elige una opción: ");
    var op = Console.ReadLine()?.Trim() ?? "";
    if (op == "0" || op.Equals("salir", StringComparison.OrdinalIgnoreCase)) break;
    else if (op == "1")
    {
        Console.Write("¿Qué buscas? (nombre, cargo, teléfono...): ");
        var q = Console.ReadLine()?.Trim() ?? "";
        Mostrar(Buscar(datos, q), q);
    }
    else if (op == "2") foreach (var c in datos) c.Imprimir();
    else if (op == "3") foreach (var c in datos.Where(c => c.Tipo == "persona")) c.Imprimir();
    else Console.WriteLine("Opción no válida.");
}
Console.WriteLine("¡Hasta luego! Confirma siempre los datos en https://www.mostoles.es/");
return 0;

static void Ayuda()
{
    Console.WriteLine("=== Páginas Amarillas del Ayuntamiento de Móstoles (Windows / .NET) ===");
    Console.WriteLine("Sin argumentos        : modo interactivo (menú)");
    Console.WriteLine("--listar              : lista todas las entradas");
    Console.WriteLine("--buscar <texto>      : busca por nombre, cargo, teléfono, área... (sin acentos)");
    Console.WriteLine("--json                : salida JSON (con --buscar o --listar)");
    Console.WriteLine("--csv <ruta>          : usa otro archivo de datos CSV (; como separador)");
    Console.WriteLine("--ayuda               : esta ayuda");
    Console.WriteLine("Ejemplos: --buscar monteserin | --buscar 010 | --buscar \"bienestar social\"");
}

static string Norm(string s) => Normalizador.Norm(s);

static string BuscarCsv(string? explicita)
{
    if (explicita != null) return explicita;
    string[] rutas = { @"datos\contactos.csv", @"../datos/contactos.csv", @"../../datos/contactos.csv",
                       "contactos.csv", "../contactos.csv", @"paquete\datos\contactos.csv" };
    foreach (var r in rutas) if (File.Exists(r)) return r;
    var dir = AppContext.BaseDirectory;
    return Path.Combine(dir, "datos", "contactos.csv");
}

static List<Contacto> Cargar(string ruta)
{
    var lista = new List<Contacto>();
    var lineas = File.ReadAllLines(ruta, Encoding.UTF8);
    for (int i = 1; i < lineas.Length; i++)
    {
        var lin = lineas[i].Trim();
        if (lin.Length == 0) continue;
        var p = lin.Split(';');
        string G(int j) => j < p.Length ? p[j].Trim() : "";
        lista.Add(new Contacto(G(0), G(1), G(2), G(3), G(4), G(5), G(6), G(7), G(8), G(9), G(10)));
    }
    return lista;
}

static List<Contacto> Buscar(List<Contacto> datos, string texto)
{
    var q = Norm(texto);
    var res = new List<Contacto>();
    if (q.Length == 0) return res;
    var terminos = Regex.Split(q, @"\s+");
    foreach (var c in datos)
    {
        var t = c.TextoBuscable();
        bool ok = true;
        foreach (var term in terminos) if (!t.Contains(term)) { ok = false; break; }
        if (ok) res.Add(c);
    }
    // Relevancia: primero las coincidencias en nombre/cargo/teléfono/correo
    // (OrderByDescending es estable: a igual puntuación manda el orden del CSV).
    int Puntuacion(Contacto c)
    {
        var clave = Norm($"{c.Nombre} {c.Cargo} {c.Telefono} {c.Email}");
        int n = 0;
        foreach (var term in terminos) if (clave.Contains(term)) n++;
        return n;
    }
    return res.OrderByDescending(Puntuacion).ToList();
}

static void Mostrar(List<Contacto> res, string q)
{
    Console.WriteLine($"Resultados para \"{q}\": {res.Count}");
    foreach (var c in res) c.Imprimir();
    if (res.Count == 0) Console.WriteLine("  (sin resultados: prueba con otro término, p. ej. \"hacienda\", \"010\" o el apellido)");
}

record Contacto(string Id, string Tipo, string Nombre, string Cargo, string Telefono, string Email,
                string Direccion, string Web, string Horario, string Notas, string Fuente)
{
    public string TextoBuscable() => Normalizador.Norm($"{Nombre} {Cargo} {Telefono} {Email} {Direccion} {Web} {Horario} {Notas} {Tipo} {Id}");
    public void Imprimir()
    {
        Console.WriteLine($"• [{Id}] {Nombre}  ({Tipo})");
        if (Cargo.Length > 0)    Console.WriteLine($"  Cargo/área : {Cargo}");
        if (Telefono.Length > 0)  Console.WriteLine($"  Teléfono   : {Telefono}");
        if (Email.Length > 0)     Console.WriteLine($"  Email      : {Email}");
        if (Direccion.Length > 0) Console.WriteLine($"  Dirección  : {Direccion.Replace('|', ',')}");
        if (Web.Length > 0)       Console.WriteLine($"  Web        : {Web}");
        if (Horario.Length > 0)   Console.WriteLine($"  Horario    : {Horario}");
        if (Notas.Length > 0)     Console.WriteLine($"  Notas      : {Notas}");
        if (Fuente.Length > 0)    Console.WriteLine($"  Fuente     : {Fuente}");
    }
    static string E(string s) => s.Replace("\\", "\\\\").Replace("\"", "\\\"").Replace("\n", " ");
    public string AJson() =>
        $"{{\"id\":\"{E(Id)}\",\"tipo\":\"{E(Tipo)}\",\"nombre\":\"{E(Nombre)}\",\"cargo_area\":\"{E(Cargo)}\",\"telefono\":\"{E(Telefono)}\",\"email\":\"{E(Email)}\",\"direccion\":\"{E(Direccion)}\",\"web\":\"{E(Web)}\",\"horario\":\"{E(Horario)}\",\"notas\":\"{E(Notas)}\",\"fuente\":\"{E(Fuente)}\"}}";
}

static class Normalizador
{
    public static string Norm(string s)
    {
        var d = s.Normalize(NormalizationForm.FormD);
        var sb = new StringBuilder();
        foreach (var ch in d) if (CharUnicodeInfo.GetUnicodeCategory(ch) != UnicodeCategory.NonSpacingMark) sb.Append(ch);
        return sb.ToString().ToLowerInvariant().Trim();
    }
}
