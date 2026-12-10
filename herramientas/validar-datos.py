#!/usr/bin/env python3
"""Valida datos/contactos.csv: columnas, ids únicos, campos obligatorios y URLs."""
import csv, re, sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
F = RAIZ / "datos" / "contactos.csv"
ESPERADO = ["id","tipo","nombre","cargo_area","telefono","email","direccion","web","horario","notas","fuente"]
errores = []

with open(F, encoding="utf-8", newline="") as fh:
    lector = csv.DictReader(fh, delimiter=";")
    if lector.fieldnames != ESPERADO:
        errores.append(f"Cabecera distinta: {lector.fieldnames}")
    filas = list(lector)

ids = set()
for n, f in enumerate(filas, start=2):
    for campo in ["id","tipo","nombre","cargo_area","fuente"]:
        if not (f.get(campo) or "").strip():
            errores.append(f"Línea {n} ({f.get('id')}): falta {campo}")
    if f["id"] in ids: errores.append(f"Línea {n}: id duplicado {f['id']}")
    ids.add(f["id"])
    if f["tipo"] not in ("persona","servicio","distrito"):
        errores.append(f"Línea {n} ({f['id']}): tipo desconocido '{f['tipo']}'")
    if f.get("web","").strip() and not re.match(r"^https://[^ ]+$", f["web"].strip()):
        errores.append(f"Línea {n} ({f['id']}): web no válida: {f['web']}")
    if f.get("email","").strip() and "@" not in f["email"]:
        errores.append(f"Línea {n} ({f['id']}): email sin @: {f['email']}")
    # ningún campo puede contener ';' extra (lo marca en None) ni saltos ocultos
    if None in f and f[None]:
        errores.append(f"Línea {n} ({f['id']}): columnas de más: {f[None]}")

def tiene(texto):
    return any(texto.lower() in (f["nombre"]+" "+f["cargo_area"]+" "+f["telefono"]).lower() for f in filas)

for obligatorio in ["Manuel Bautista", "Gabriel Monteserín", "010", "91 664 75 00"]:
    if not tiene(obligatorio):
        errores.append(f"Falta una entrada clave: {obligatorio}")

personas = [f for f in filas if f["tipo"]=="persona"]
if len(personas) < 12:
    errores.append(f"Solo hay {len(personas)} personas de referencia (se esperaban >=12: alcalde + 11 concejales)")

print(f"Filas: {len(filas)} (personas={len(personas)})")
if errores:
    print("ERRORES:")
    for e in errores: print(" -", e)
    sys.exit(1)
print("OK: datos/contactos.csv válido")
