# Demo · Conversión de pipelines vía PR (N1)

Un agente traduce un pipeline de Azure DevOps o GitLab CI a GitHub Actions
y abre un PR explicando **qué mapeó y qué no pudo mapear**.

**Nivel de autonomía: N1** — el agente abre el PR; un humano revisa y mergea.

## Por qué N1 y no N3

Escribir workflows es reversible (entra por PR) pero el costo de un pipeline mal
traducido en producción es alto → el humano queda en el loop. El PR se auto-documenta:
governance sin fricción.

## La cicatriz que parió este diseño

Las primeras conversiones salían pobres: el agente "sabía" YAML pero no conocía los
mapeos no obvios entre plataformas. La solución no fue un mejor modelo, fue **darle la
habilidad**: mapeos documentados ([`mappings.md`](mappings.md)) + ejemplos + evals que
miden calidad de conversión ANTES de subir el dial.

## Archivos

- [`converter-prompt.md`](converter-prompt.md) — prompt con proceso, formato del PR y guardrails
- [`mappings.md`](mappings.md) — tabla de equivalencias ADO / GitLab CI → GitHub Actions (extendela con tus casos)

## Flujo

```
pipeline origen (azure-pipelines.yml / .gitlab-ci.yml)
        │
        ▼
agente: traduce usando mappings.md → clasifica cada bloque en
        [mapeado | aproximado | SIN EQUIVALENTE]
        │
        ▼
abre PR: workflow nuevo + tabla de mapeo + dudas declaradas
        │
        ▼
humano revisa la tabla (no todo el YAML) → mergea
```
