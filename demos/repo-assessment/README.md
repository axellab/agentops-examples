# Demo · Repo assessment con evidencia (N2–3)

Versión mínima reproducible del patrón de discovery: un agente escanea un repo
(GitLab / Bitbucket / ADO / local) y produce un assessment de migración **con evidencia
y rúbrica**, no con números mágicos.

**Nivel de autonomía: N2–3** — credenciales read-only ⇒ blast radius ≈ 0.
La máxima autonomía se la dan sus permisos, no su inteligencia.

## Qué produce

Un `assessment.md` por repo con: inventario (LOC, lenguajes, actividad, owners),
análisis de pipelines (tool, stages, tasks custom), deuda visible (deps vulnerables,
docs desactualizadas) y **estimación de esfuerzo según la rúbrica** — cada afirmación
con su `archivo:línea`.

## Archivos

- [`assessment-prompt.md`](assessment-prompt.md) — prompt del agente, con la rúbrica de [`../../rules/estimacion.md`](../../rules/estimacion.md) como contexto obligatorio
- [`run.sh`](run.sh) — esqueleto de orquestación: fan-out de un agente por repo

## Escalar a una organización

El patrón de la plataforma real: listar repos por API → un agente por repo en paralelo
(cada uno con su budget) → un agente agregador que consolida y reporta P50/P90.
El agregador NUNCA re-estima: solo suma lo que los agentes de repo justificaron.

```
lista de repos ──▶ [agente repo 1] ──▶ assessment-1.md ─┐
              ├──▶ [agente repo 2] ──▶ assessment-2.md ─┼──▶ [agregador] ──▶ reporte org (P50/P90)
              └──▶ [agente repo N] ──▶ assessment-N.md ─┘
```
