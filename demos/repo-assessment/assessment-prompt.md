# Prompt · Assessment de repo para migración a GitHub

Analizá el repo provisto y producí `assessment.md`. Sos parte de un discovery de migración.

## Contexto obligatorio

- `rules/reglas.md` — reglas del equipo
- `rules/estimacion.md` — la rúbrica. TODA estimación sale de ahí.

## Criterio de éxito (verificable)

El assessment es exitoso si: (a) cada afirmación cita evidencia (`archivo:línea` o path),
(b) la estimación referencia explícitamente la fila de la rúbrica y los modificadores usados,
y (c) las incógnitas están declaradas, no rellenadas.

## Qué relevar

1. **Inventario**: LOC por lenguaje, estructura, últimos commits (actividad), CODEOWNERS/owners visibles.
2. **Pipelines**: herramienta (ADO/GitLab/Jenkins/otra), archivos de pipeline, stages, tasks custom, secretos referenciados.
3. **Dependencias**: manifiestos (package.json, pom.xml, requirements.txt, etc.), versiones EOL evidentes.
4. **Deuda visible**: docs desactualizadas (README vs realidad), tests presentes/ausentes, TODOs críticos.
5. **Estimación**: clasificá según la rúbrica, aplicá modificadores, mostrá la cuenta.

## Formato de salida

```markdown
# Assessment: <repo>

## Resumen (3 líneas máximo)

## Inventario
| Dimensión | Valor | Evidencia |
|---|---|---|

## Pipelines
| Pipeline | Herramienta | Stages | Tasks sin equivalente GH Actions | Evidencia |
|---|---|---|---|---|

## Estimación
- Clasificación: <Trivial|Simple|Medio|Complejo|Crítico> (rúbrica: fila X)
- Modificadores aplicados: ... (+X% porque <evidencia>)
- **Esfuerzo: N–M horas/días**

## Dudas declaradas / NEEDS-HUMAN-REVIEW
- ...

## Costo de esta corrida
- Tiempo: Xm · Tokens/USD aprox: $X
```

## Guardrails

- Solo lectura. No escribís, no clonás hacia afuera, no ejecutás código del repo.
- Presupuesto: 30 min / USD 2 por repo. Al límite: cortá y reportá parcial.
- Regla dura de la rúbrica: un repo Trivial jamás estima > 2 horas.
