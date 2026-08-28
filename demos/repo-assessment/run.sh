#!/usr/bin/env bash
# Fan-out mínimo: un agente de assessment por repo, en paralelo, cada uno con su budget.
# Adaptá la función run_agent a tu proveedor (Claude API, agente CLI, etc.).
set -euo pipefail

REPOS_FILE="${1:?Uso: ./run.sh repos.txt  (un repo por línea: URL o path local)}"
OUT_DIR="assessments"
MAX_PARALLEL=5          # guardrail: no fundas el rate limit ni la billetera
BUDGET_USD_PER_REPO=2   # guardrail: budget por corrida (cicatriz #3)

mkdir -p "$OUT_DIR"

run_agent() {
  local repo="$1"
  local name
  name=$(basename "$repo" .git)
  echo "[assessment] $name — inicio"

  # Reemplazá por tu agente. Claves del diseño:
  #  --read-only        : credenciales de solo lectura ⇒ N2-3 sin miedo
  #  --max-cost-usd     : budget duro por corrida
  #  contexto: reglas + rúbrica SIEMPRE (cicatriz #1)
  your-agent-cli run \
    --prompt-file demos/repo-assessment/assessment-prompt.md \
    --context rules/reglas.md \
    --context rules/estimacion.md \
    --repo "$repo" \
    --read-only \
    --max-cost-usd "$BUDGET_USD_PER_REPO" \
    --timeout-minutes 30 \
    --output "$OUT_DIR/${name}.md" \
    || echo "[assessment] $name — FALLÓ (queda registrado, no frena al resto)"

  echo "[assessment] $name — fin"
}

export -f run_agent
export OUT_DIR BUDGET_USD_PER_REPO

# Fan-out con paralelismo acotado
xargs -a "$REPOS_FILE" -P "$MAX_PARALLEL" -I {} bash -c 'run_agent "$@"' _ {}

echo ""
echo "Assessments en $OUT_DIR/. Siguiente paso: agregador (P50/P90) — nunca re-estima,"
echo "solo consolida lo que cada agente justificó con evidencia."
