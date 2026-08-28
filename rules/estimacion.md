# Rúbrica de estimación de esfuerzo de migración

Nace de una cicatriz real: sin criterios, un agente estimó **3 días** para migrar
un repo de prueba con 2 archivos. El LLM pone el razonamiento; el criterio lo ponemos nosotros.

## Clasificación de complejidad por repo

| Tamaño | Señales | Esfuerzo base |
|---|---|---|
| **Trivial** | < 20 archivos, sin pipeline o pipeline de 1 stage, sin secretos | 0.5–2 horas |
| **Simple** | < 5k LOC, 1 pipeline estándar, < 5 variables/secretos | 2–8 horas |
| **Medio** | 5k–50k LOC, pipelines multi-stage, integraciones (artifacts, registries) | 1–3 días |
| **Complejo** | > 50k LOC, pipelines custom (tasks propias, agents self-hosted), submódulos, LFS | 3–10 días |
| **Crítico** | Todo lo anterior + compliance, ventanas de corte, dependencias entre repos | estimar con humano |

## Modificadores

- +30% si el pipeline usa tasks/plugins sin equivalente directo en GitHub Actions (listarlos).
- +20% si hay secretos sin gestor centralizado (habrá que migrarlos a Environments/Secrets).
- +50% si no hay tests: la validación de la migración será manual.
- −20% si el repo está inactivo (> 12 meses sin commits): candidato a archivar, no migrar.

## Reglas duras

1. Toda estimación cita las señales que la justifican (`archivo:línea`, config del pipeline).
2. Un repo "Trivial" JAMÁS puede estimar más de 2 horas. Si el cálculo da más, hay un error: marcá `NEEDS-HUMAN-REVIEW`.
3. La suma de una organización se reporta por percentiles (P50 / P90), nunca como un único número mágico.
