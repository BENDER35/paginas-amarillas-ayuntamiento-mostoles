import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.text.Normalizer;
import java.util.*;

/**
 * Páginas Amarillas del Ayuntamiento de Móstoles — versión Linux (Java).
 * Buscador de datos de contacto y personas de referencia.
 * Sin dependencias externas: solo JDK 11+.
 *
 * Uso:
 *   java PaginasAmarillasMostoles            (modo interactivo)
 *   java -jar buscador.jar --listar
 *   java -jar buscador.jar --buscar hacienda
 *   java -jar buscador.jar --buscar "91 664" --json
 *   java -jar buscador.jar --csv datos/contactos.csv --listar
 */
public class PaginasAmarillasMostoles {
    static final String PROGRAMA = "Páginas Amarillas del Ayuntamiento de Móstoles";
    static final String[] CAMPOS = {"id","tipo","nombre","cargo_area","telefono","email","direccion","web","horario","notas","fuente"};

    static class Contacto {
        String id="", tipo="", nombre="", cargo="", telefono="", email="", direccion="", web="", horario="", notas="", fuente="";
        String textoBuscable() {
            return norm(nombre+" "+cargo+" "+telefono+" "+email+" "+direccion+" "+web+" "+horario+" "+notas+" "+tipo+" "+id);
        }
        void imprimir() {
            System.out.println("• ["+id+"] "+nombre+"  ("+tipo+")");
            if (!cargo.isEmpty())     System.out.println("  Cargo/área : "+cargo);
            if (!telefono.isEmpty())  System.out.println("  Teléfono   : "+telefono);
            if (!email.isEmpty())     System.out.println("  Email      : "+email);
            if (!direccion.isEmpty()) System.out.println("  Dirección  : "+direccion.replace("|", ", "));
            if (!web.isEmpty())       System.out.println("  Web        : "+web);
            if (!horario.isEmpty())   System.out.println("  Horario    : "+horario);
            if (!notas.isEmpty())     System.out.println("  Notas      : "+notas);
            if (!fuente.isEmpty())    System.out.println("  Fuente     : "+fuente);
        }
        String aJson() {
            return "{\"id\":\""+esc(id)+"\",\"tipo\":\""+esc(tipo)+"\",\"nombre\":\""+esc(nombre)
                 +"\",\"cargo_area\":\""+esc(cargo)+"\",\"telefono\":\""+esc(telefono)+"\",\"email\":\""+esc(email)
                 +"\",\"direccion\":\""+esc(direccion)+"\",\"web\":\""+esc(web)+"\",\"horario\":\""+esc(horario)
                 +"\",\"notas\":\""+esc(notas)+"\",\"fuente\":\""+esc(fuente)+"\"}";
        }
    }

    static String esc(String s){ return s.replace("\\","\\\\").replace("\"","\\\"").replace("\n"," "); }
    static String norm(String s){
        if (s==null) return "";
        return Normalizer.normalize(s, Normalizer.Form.NFD).replaceAll("\\p{M}+","").toLowerCase(Locale.ROOT).trim();
    }

    static List<Contacto> cargar(Path csv) throws IOException {
        List<Contacto> lista = new ArrayList<>();
        List<String> lineas = Files.readAllLines(csv, StandardCharsets.UTF_8);
        for (int i=1;i<lineas.size();i++){
            String lin = lineas.get(i).trim();
            if (lin.isEmpty()) continue;
            String[] p = lin.split(";", -1);
            Contacto c = new Contacto();
            c.id=get(p,0); c.tipo=get(p,1); c.nombre=get(p,2); c.cargo=get(p,3); c.telefono=get(p,4);
            c.email=get(p,5); c.direccion=get(p,6); c.web=get(p,7); c.horario=get(p,8); c.notas=get(p,9); c.fuente=get(p,10);
            lista.add(c);
        }
        return lista;
    }
    static String get(String[] p,int i){ return i<p.length?p[i].trim():""; }

    static Path buscarCsv(String explicita) {
        if (explicita!=null) return Paths.get(explicita);
        String[] rutas = {"datos/contactos.csv","../datos/contactos.csv","../../datos/contactos.csv",
                          "contactos.csv","../contactos.csv","libro/datos/contactos.csv","paquete/datos/contactos.csv"};
        for (String r: rutas){ Path p=Paths.get(r); if (Files.exists(p)) return p; }
        // junto al jar / junto al .class
        try {
            Path dir = Paths.get(PaginasAmarillasMostoles.class.getProtectionDomain().getCodeSource().getLocation().toURI());
            if (Files.isDirectory(dir)) {
                Path[] cand = {dir.resolve("datos/contactos.csv"), dir.resolve("../datos/contactos.csv"), dir.resolve("contactos.csv")};
                for (Path p: cand) if (Files.exists(p)) return p;
            } else {
                Path d = dir.getParent();
                if (d!=null){ Path[] cand={d.resolve("datos/contactos.csv"), d.resolve("../datos/contactos.csv")};
                    for (Path p: cand) if (Files.exists(p)) return p; }
            }
        } catch (Exception ignored) {}
        return Paths.get(rutas[0]);
    }

    static List<Contacto> buscar(List<Contacto> datos, String texto){
        String q = norm(texto);
        List<Contacto> r = new ArrayList<>();
        if (q.isEmpty()) return r;
        String[] terminos = q.split("\\s+");
        for (Contacto c: datos){
            String t = c.textoBuscable();
            boolean ok = true;
            for (String term: terminos) if (!t.contains(term)) { ok=false; break; }
            if (ok) r.add(c);
        }
        // Relevancia: primero las coincidencias en nombre/cargo/teléfono/correo,
        // luego el resto en su orden original (estable).
        r.sort((a,b) -> Integer.compare(puntuacion(b,terminos), puntuacion(a,terminos)));
        return r;
    }
    static int puntuacion(Contacto c, String[] terminos){
        String clave = norm(c.nombre+" "+c.cargo+" "+c.telefono+" "+c.email);
        int n=0; for (String t: terminos) if (clave.contains(t)) n++;
        return n;
    }

    static void mostrar(List<Contacto> res, String q){
        System.out.println("Resultados para \""+q+"\": "+res.size());
        for (Contacto c: res) c.imprimir();
        if (res.isEmpty()) System.out.println("  (sin resultados: prueba con otro término, p. ej. \"hacienda\", \"010\" o el apellido)");
    }

    static void ayuda(){
        System.out.println("=== "+PROGRAMA+" (Linux / Java) ===");
        System.out.println("Sin argumentos        : modo interactivo (menú)");
        System.out.println("--listar              : lista todas las entradas");
        System.out.println("--buscar <texto>      : busca por nombre, cargo, teléfono, área... (sin acentos)");
        System.out.println("--json                : salida JSON (con --buscar o --listar)");
        System.out.println("--csv <ruta>          : usa otro archivo de datos CSV (; como separador)");
        System.out.println("--ayuda               : esta ayuda");
        System.out.println("Ejemplos: --buscar monteserin | --buscar 010 | --buscar \"bienestar social\"");
    }

    public static void main(String[] args) throws Exception {
        String csv=null, consulta=null; boolean listar=false, json=false;
        for (int i=0;i<args.length;i++){
            switch(args[i]){
                case "--ayuda": case "-h": case "--help": case "ayuda": ayuda(); return;
                case "--listar": case "--all": case "listar": listar=true; break;
                case "--json": json=true; break;
                case "--csv": if (i+1<args.length) csv=args[++i]; break;
                case "--buscar": case "buscar": if (i+1<args.length) consulta=args[++i]; break;
                default: if (consulta==null) consulta=args[i]; else consulta+=" "+args[i];
            }
        }
        Path ruta = buscarCsv(csv);
        if (!Files.exists(ruta)){
            System.err.println("No se encuentra el archivo de datos: "+ruta.toAbsolutePath());
            System.err.println("Busca en datos/contactos.csv o indica --csv <ruta>");
            System.exit(2);
        }
        List<Contacto> datos = cargar(ruta);

        if (json){
            List<Contacto> res = (consulta!=null)? buscar(datos,consulta) : datos;
            System.out.println("[");
            for (int i=0;i<res.size();i++) System.out.println(res.get(i).aJson()+(i<res.size()-1?",":""));
            System.out.println("]");
            return;
        }
        if (listar){ System.out.println("=== "+PROGRAMA+" — todas las entradas ("+datos.size()+") ==="); datos.forEach(Contacto::imprimir); return; }
        if (consulta!=null){ mostrar(buscar(datos,consulta), consulta); return; }

        // Modo interactivo
        System.out.println("=== "+PROGRAMA+" ===");
        System.out.println("Datos: "+ruta+" ("+datos.size()+" entradas) · Fuente oficial: https://www.mostoles.es/");
        Scanner sc = new Scanner(System.in, StandardCharsets.UTF_8.name());
        while (true){
            System.out.println("\n1) Buscar   2) Listar todo   3) Listar personas de referencia   0) Salir");
            System.out.print("Elige una opción: "); System.out.flush();
            if (!sc.hasNextLine()) break;
            String op = sc.nextLine().trim();
            if (op.equals("0")||op.equalsIgnoreCase("salir")||op.equalsIgnoreCase("exit")) break;
            else if (op.equals("1")){
                System.out.print("¿Qué buscas? (nombre, cargo, teléfono...): "); System.out.flush();
                String q = sc.hasNextLine()? sc.nextLine().trim() : "";
                mostrar(buscar(datos,q), q);
            } else if (op.equals("2")){ datos.forEach(Contacto::imprimir); }
            else if (op.equals("3")){ datos.stream().filter(c->c.tipo.equals("persona")).forEach(Contacto::imprimir); }
            else System.out.println("Opción no válida.");
        }
        System.out.println("¡Hasta luego! Confirma siempre los datos en https://www.mostoles.es/");
    }
}
