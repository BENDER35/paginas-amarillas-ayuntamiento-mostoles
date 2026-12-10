#!/bin/bash
# Espejo manual/manual-asistido GitHub <-> GitLab (bidireccional, anti-bucles).
# Uso: ./scripts/mirror_push.sh
# - Baja lo último de AMBOS remotos, comprueba divergencia y empuja al que vaya detrás
#   (solo fast-forward; si han divergido, aborta y pide merge manual).
# - El espejo AUTOMATICO vive en CI (ver docs/MIRROR.md):
#     GitHub -> GitLab : .github/workflows/mirror-a-gitlab.yml (+ pull mirror nativo de GitLab)
#     GitLab -> GitHub : .gitlab-ci.yml (mirror-a-github) + sondeo .github/workflows/mirror-desde-gitlab.yml
set -eu
cd "$(dirname "$0")/.."
BRANCH="$(git rev-parse --abbrev-ref HEAD)"
echo "Rama: $BRANCH"
git fetch origin --tags --quiet || true
git fetch gitlab --tags --quiet || true

LOCAL=$(git rev-parse HEAD)
GH=$(git rev-parse origin/$BRANCH 2>/dev/null || echo "")
GL=$(git rev-parse gitlab/$BRANCH 2>/dev/null || echo "")
echo "LOCAL=$LOCAL"
echo "GITHUB=$GH"
echo "GITLAB=$GL"

empujar() { # remoto destino
  echo "Empujando a $1 ..."
  git push "$1" "$BRANCH" || return 1
  git push "$1" --tags || echo "Nota: alguna etiqueta ya existía en $1 (normal si se espejó antes)"
}

if [ -n "$GH" ] && [ -n "$GL" ] && [ "$GH" != "$GL" ]; then
  if git merge-base --is-ancestor "$GH" "$GL"; then
    echo "GitLab va por delante: empujando GitLab -> GitHub"
    git push origin "$GL:$BRANCH"
  elif git merge-base --is-ancestor "$GL" "$GH"; then
    echo "GitHub va por delante: empujando GitHub -> GitLab"
    empujar gitlab
  else
    echo "ERROR: historias divergentes GitHub/GitLab. Resuelve con un merge local y vuelve a ejecutar."
    exit 1
  fi
else
  empujar origin
  empujar gitlab
fi
echo "Espejo sincronizado: $(git rev-parse --short HEAD)"
git ls-remote origin "refs/heads/$BRANCH"
git ls-remote gitlab "refs/heads/$BRANCH"
