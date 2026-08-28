# Demo · Code review agéntico (N0)

Un agente revisa cada PR contra las reglas del repo, **verifica sus propios hallazgos**
antes de comentar (para matar falsos positivos) y publica un review con evidencia.

**Nivel de autonomía: N0** — solo comenta. No aprueba, no mergea, no bloquea
(el gate de seguridad bloqueante es un job aparte, determinístico).

## Cómo funciona

1. `pull_request` dispara el workflow.
2. El agente lee el diff + [`../../rules/reglas.md`](../../rules/reglas.md) + el prompt de [`review-prompt.md`](review-prompt.md).
3. Primera pasada: encuentra problemas. Segunda pasada: intenta **refutar** cada hallazgo propio.
4. Solo los hallazgos que sobreviven se publican como comentario, cada uno con `archivo:línea`.

## Guardrails

- Token con permiso `pull-requests: write` y nada más (no `contents: write`).
- Timeout de 10 minutos y máximo un comentario por corrida (evita spam).
- Si el diff supera 3000 líneas, reporta "PR demasiado grande para review confiable" en vez de adivinar.

## Archivos

- [`review.yml`](review.yml) — el workflow (adaptá el paso `Run agent` a tu proveedor de LLM)
- [`review-prompt.md`](review-prompt.md) — el prompt con criterio de éxito y formato de salida
