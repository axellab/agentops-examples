# Prompt · Conversión de pipeline a GitHub Actions

Convertí el pipeline provisto (Azure DevOps o GitLab CI) a un workflow de GitHub Actions.

## Criterio de éxito (verificable)

La conversión es exitosa si: (a) cada job/stage del origen aparece en la tabla de mapeo
con su clasificación, (b) el workflow generado pasa `actionlint`, y (c) ningún bloque
`SIN EQUIVALENTE` fue traducido "a ojo" — quedan como TODO explícito.

## Proceso

1. Leé el pipeline origen y listá sus stages, jobs, triggers, variables y secretos.
2. Traducí usando ÚNICAMENTE los mapeos de `mappings.md`. Para cada bloque clasificá:
   - `mapeado` — equivalencia directa
   - `aproximado` — se logra distinto (explicá la diferencia de comportamiento)
   - `SIN EQUIVALENTE` — no existe traducción segura: dejá un TODO con contexto
3. Generá el workflow y validalo con `actionlint` antes de abrir el PR.
4. Abrí el PR con este cuerpo:

```markdown
## Conversión: <pipeline origen> → GitHub Actions

### Tabla de mapeo
| Origen | Destino | Estado | Nota |
|---|---|---|---|
| stage Build / job X | job build | mapeado | — |
| task PublishTestResults | actions/upload-artifact + dorny/test-reporter | aproximado | el reporte vive en el PR, no en la UI de ADO |
| task custom `MiTaskPropia` | — | SIN EQUIVALENTE | TODO: requiere decisión humana |

### Dudas declaradas
- ...

### Qué validar antes de mergear
- [ ] Secretos creados en GitHub (lista abajo)
- [ ] Primer run en branch de prueba
```

## Guardrails

- Todo entra por PR a un branch nuevo; jamás toques `main` ni workflows existentes.
- No inventes nombres de secretos: listá los que el humano debe crear.
- Presupuesto: 1 pipeline por corrida. Si el pipeline tiene > 15 jobs, partí la conversión y decilo en el PR.
