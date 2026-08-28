# AgentOps: construí autonomía para escalar

Material companion de la charla en **DevOpsDays Lima 2026** — [slides y demos].

> La automatización clásica escala scripts; los agentes escalan criterio.
> Pero criterio sin guardrails es caos: **la autonomía se gana por niveles**,
> igual que la confianza en un miembro nuevo del equipo.

## El framework en 3 preguntas

### 1 · ¿Dónde? — La matriz toil × riesgo

|  | **Bajo toil** | **Alto toil** |
|---|---|---|
| **Alto riesgo** | Humano con copiloto (releases, migraciones críticas) | Agente + approval flow (code review, fixes de pipeline) |
| **Bajo riesgo** | Dejalo manual (no vale la pena) | **Agente autónomo** (docs, análisis de repos, triage) ← empezá acá |

### 2 · ¿Cómo? — Checklist de diseño

- [ ] **Tarea con criterio de éxito verificable** — si no podés verificar el resultado, no podés confiar en él
- [ ] **Tools mínimos** — el agente de docs no necesita permisos de deploy
- [ ] **Reglas del equipo versionadas en el repo** — el criterio se codifica y se revisa por PR ([ejemplo](rules/reglas.md))
- [ ] **Guardrails explícitos** — qué NUNCA puede hacer, escrito antes del primer run
- [ ] **Output con evidencia** — links, diffs y ejemplos; no conclusiones mágicas

### 3 · ¿Cuánto? — El dial de autonomía

| Nivel | Qué hace | Cuándo |
|---|---|---|
| **N0** | Sugiere: comenta y propone, no toca nada | Siempre el punto de partida |
| **N1** | Actúa con aprobación: abre el PR, un humano mergea | Cuando N0 demostró precisión |
| **N2** | Actúa y reporta: ejecuta, deja audit trail | Acciones reversibles, supervisión async |
| **N3** | Autónomo auditado | Solo lo reversible y de bajo blast radius (p. ej. lectura) |

**Regla de oro:** `autonomía ∝ reversibilidad × blast radius`. Nunca arranques en N3.
Arrancá en N0 → medí (precisión, falsos positivos, tiempo, costo) → subí el dial **solo con evidencia**.

## Demos

| Demo | Qué muestra | Nivel |
|---|---|---|
| [`demos/repo-assessment`](demos/repo-assessment) | Discovery y assessment de un repo con evidencia y rúbrica de estimación | N2–3 (read-only) |
| [`demos/code-review-action`](demos/code-review-action) | Code review agéntico en GitHub Actions, con verificación de hallazgos | N0 |
| [`demos/pipeline-converter`](demos/pipeline-converter) | Conversión de pipelines (ADO / GitLab CI → GitHub Actions) vía PR | N1 |

## Verificación adversarial

Cuando el agente escribe o juzga, los guardrails estáticos no alcanzan: la respuesta es
**otro agente cuyo trabajo es refutar lo que hizo el primero**.

→ [**adversarial-testing-toolkit**](https://github.com/axellab/adversarial-testing-toolkit) — plugin open source para Claude Code.

## Las cicatrices (para que no repitas las nuestras)

1. **"3 días para migrar 2 archivos"** — sin criterios de estimación, el agente no es autónomo: es creativo. → Rúbricas versionadas ([`rules/estimacion.md`](rules/estimacion.md)).
2. **El traductor que no sabía traducir** — las habilidades se construyen y se miden, no se asumen. → Mapeos documentados + evals antes de subir el dial.
3. **5 USD por… nada** — guardrails mal calibrados = pagar por ruido. → Budgets por corrida + definición de "respuesta útil". FinOps aplica a agentes.

**Escalá confianza antes que autonomía.**

## Licencia

MIT — usalo, rompelo, mejoralo.
