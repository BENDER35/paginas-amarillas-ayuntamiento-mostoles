# 🔁 Espejo automático bidireccional GitHub ↔ GitLab

Este proyecto vive en dos sitios a la vez:

- **GitHub:** <https://github.com/BENDER35/paginas-amarillas-ayuntamiento-mostoles>
- **GitLab:** <https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-mostoles>

Ninguno de los dos puede ser «el único» espejo del otro en los dos sentidos a la vez
(los espejos nativos son de un solo sentido y, mal configurados, entran en bucle).
Por eso el espejo bidireccional se reparte en **dos mitades automáticas + un sondeo**,
todas *fast-forward only* (si un destino ya tiene esos commits, responde
«Everything up-to-date» y la cadena termina sin bucles):

| Dirección | Mecanismo | Archivo |
|---|---|---|
| **GitHub → GitLab** | GitHub Action al hacer push a `main` y al etiquetar `v*` (requiere el secreto `GITLAB_MIRROR_TOKEN`; aquí es un *Project Access Token* de GitLab con `write_repository`, creado por API, caduca el 2027-12-10). El *pull mirror* nativo de GitLab devuelve **403** en esta cuenta/plan (comprobado vía API `PUT /projects/:id/mirror/pull`), por eso este es el mecanismo | `.github/workflows/mirror-a-gitlab.yml` |
| **GitLab → GitHub** | Trabajo de GitLab CI en cada pipeline de `main` (requiere la variable `GH_MIRROR_TOKEN`) | `.gitlab-ci.yml` → `mirror-a-github` |
| **GitLab → GitHub (red de seguridad)** | Sondeo cada 10 min desde GitHub Actions: si GitLab va por delante, hace push a GitHub. No gasta cuota de GitLab CI y no necesita secretos (fetch público de GitLab + token automático de GitHub) | `.github/workflows/mirror-desde-gitlab.yml` |
| **Manual asistido** | Script local que baja de ambos, detecta divergencias y empuja solo al que va detrás | `scripts/mirror_push.sh` |

## Verificación (lo que se comprobó el 2026-12-10, en vivo en ambos sentidos)

1. **GitLab → GitHub:** un commit vacío pushed **solo a GitLab** (`cbed874`) apareció en
   GitHub minutos después al lanzar el sondeo `mirror-desde-gitlab.yml` («GitLab va por
   delante: empujando a GitHub (fast-forward)… Espejo GitLab -> GitHub hecho: cbed874»).
2. **GitHub → GitLab:** un commit vacío pushed **solo a GitHub** (`bf7003c`) llegó a GitLab
   con el push automático a `main`, sin tocar GitLab a mano (workflow `mirror-a-gitlab`).
3. **Estado final:** `git ls-remote` de ambos remotos dan el mismo SHA en `main`.

Esos dos commits vacíos («verificacion espejo…») quedan en el historial a propósito:
son la evidencia de la prueba. Los pipelines de **GitLab CI** en cambio aparecen en
`failed` por `ci_quota_exceeded` (cuota de CI de la cuenta, ajena al código: la misma
batería pasa en local y en GitHub Actions); por eso la dirección GitLab → GitHub usa
además el **sondeo cada 10 min**, que no consume cuota de GitLab CI.

```bash
git ls-remote origin refs/heads/main   # mismo SHA
git ls-remote gitlab refs/heads/main   # mismo SHA
gh workflow run mirror-desde-gitlab.yml   # el sondeo: "Al dia" o espeja GitLab->GitHub
```

## Secretos necesarios (opcionales pero recomendados)

| Dónde | Nombre | Valor |
|---|---|---|
| GitHub → Settings → Secrets → Actions | `GITLAB_MIRROR_TOKEN` | *Project Access Token* de GitLab con `write_repository` (creado por API; caduca 2027-12-10) |
| GitLab → Settings → CI/CD → Variables | `GH_MIRROR_TOKEN` | PAT de GitHub con permiso `repo` |

Sin ellos los workflows ocupados **no fallan**: avisan («espejo omitido») y el sondeo
cada 10 minutos sigue cubriendo la dirección GitLab → GitHub, mientras que
`scripts/mirror_push.sh` cubre ambas desde tu máquina.

## Si divergen las historias

Si alguien empuja commits distintos al mismo sitio, el espejo aborta a propósito.
Resuelve con un merge local (`git fetch origin gitlab && git merge origin/main gitlab/main`),
prueba (`./probar-todo.sh`) y vuelve a ejecutar `scripts/mirror_push.sh`.
