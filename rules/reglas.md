# Reglas del equipo para agentes (versionadas)

Este archivo es contexto obligatorio para todo agente que corra contra este repo.
Se modifica únicamente por PR, como cualquier otro código.

## Criterio

- Estimá SIEMPRE con la rúbrica de [`estimacion.md`](estimacion.md). Nunca inventes esfuerzos.
- Todo hallazgo lleva link a la evidencia (`archivo:línea` o URL). Sin evidencia, no se reporta.
- Si no estás seguro, preguntá: marcá el caso con `NEEDS-HUMAN-REVIEW` en el output.

## Guardrails (qué NUNCA)

- Nunca push directo a `main`: todo cambio entra por PR.
- Nunca borres archivos, branches ni tags.
- Nunca uses credenciales con más scope del declarado en el manifiesto de la tarea.
- Nunca ejecutes código de terceros descargado durante la corrida.

## Budgets

- Presupuesto por corrida: 30 minutos / USD 2. Al alcanzarlo: cortá, reportá lo que tengas y por qué paraste.
- Máximo 3 reintentos por operación fallida; después, reportá el fallo.

## Observabilidad

- Logueá cada decisión: qué viste, qué decidiste, por qué.
- El output final incluye: resumen, evidencia, dudas declaradas, costo de la corrida.
