# Mapeos: Azure DevOps / GitLab CI → GitHub Actions

Tabla viva: extendela con cada caso nuevo que resuelvas. Esta es "la habilidad" del agente —
sin ella, traduce a ojo y nace la cicatriz #2.

## Estructura

| Concepto origen | ADO | GitLab CI | GitHub Actions |
|---|---|---|---|
| Pipeline | `azure-pipelines.yml` | `.gitlab-ci.yml` | `.github/workflows/*.yml` |
| Stage | `stages:` | `stages:` | jobs + `needs:` (no hay stages nativos) |
| Job | `jobs:` | job top-level | `jobs.<id>` |
| Step | `steps:` | `script:` | `steps:` |
| Template/include | `templates` / `extends` | `include:` / `extends:` | reusable workflows (`workflow_call`) / composite actions |

## Triggers

| Origen | GitHub Actions |
|---|---|
| ADO `trigger: branches` | `on.push.branches` |
| ADO `pr:` | `on.pull_request` |
| GitLab `rules: if $CI_PIPELINE_SOURCE == "merge_request_event"` | `on.pull_request` |
| ADO `schedules:` / GitLab `pipeline schedules` (UI) | `on.schedule.cron` (¡en UTC!) |
| GitLab `when: manual` | `on.workflow_dispatch` o environment con required reviewers |

## Ejecución

| Origen | GitHub Actions |
|---|---|
| ADO `pool: vmImage` | `runs-on:` |
| Self-hosted agents / GitLab runners con tags | `runs-on: [self-hosted, <label>]` |
| ADO `dependsOn` / GitLab `needs:` | `needs:` |
| ADO `condition:` | `if:` |
| GitLab `artifacts:` / ADO `PublishBuildArtifacts` | `actions/upload-artifact` + `actions/download-artifact` |
| GitLab `cache:` | `actions/cache` |
| ADO variable groups / GitLab CI/CD variables | Secrets + Variables (repo/org/environment) |
| ADO Environments + approvals / GitLab protected environments | Environments con required reviewers ← **acá vive el approval flow** |
| GitLab `services:` (p. ej. postgres) | `jobs.<id>.services` |
| ADO `PublishTestResults` | sin equivalente nativo — aproximar con `dorny/test-reporter` |

## Sin equivalente directo (declarar SIEMPRE)

- Tasks custom de la organización (extensiones ADO propias)
- GitLab `dast`/`sast` templates → GitHub Advanced Security (licencia aparte)
- ADO deployment jobs con estrategias `canary`/`rolling` → reimplementar con environments + pasos explícitos
