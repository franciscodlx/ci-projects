# ci-hub (franciscodlx)

CI/CD centralizado de los repos personales de **github.com/franciscodlx**. Los repos
de app solo guardan *stubs* que llaman a los workflows reutilizables de aquí.

## Workflows reutilizables

| Workflow | Qué hace |
|---|---|
| `laravel-ci.yml` | quality, advisory, tests en matriz PHP, Postgres/Redis opcionales |
| `node-ci.yml` | detecta npm/pnpm/yarn, instala, corre comandos |
| `terraform.yml` | `validate` / `plan` / `apply` (soporta `binary: tofu`) |
| `cloudflare-workers-deploy.yml` | build + deploy a Workers (OpenNext) |
| `secret-scan.yml` | gitleaks sobre todo el historial |
| `hub-lint.yml` | actionlint de este repo |

`laravel-ci`, `node-ci`, `terraform` y `secret-scan` son **idénticos** a los de
`fcodvlpr/ci-hub`. Si cambias uno, cópialo al otro hub (ver ruta de mejora, etapa 4).

## Stubs por repo (`callers/`)

| Repo | Local | Stubs | Estado |
|---|---|---|---|
| challenge_laravel_react | laravel/challenge_laravel | `ci.yml` | **nuevo**, allow-failure |
| infra | infra/franciscodlx | `tofu.yml` | **nuevo**, solo validate (estado aún local) |
| voicify-note | muse/voicify-note | `ci.yml` | migra 1:1 |
| vozcadia | laravel/stackposts | `ci.yml` | **nuevo**: sintaxis PHP + Pint advisory |
| gravity | web/react/gravity | `ci.yml` | **nuevo**, allow-failure |
| articles-management | web/react/articles-management | `ci.yml` | **nuevo**, allow-failure |
| portafolio | web/react/portfolio | `ci.yml` | **nuevo**; deploy opcional con `CF_DEPLOY=true` |

## Puesta en marcha

```bash
cd ~/Dev/ci/github-franciscodlx
gh repo create franciscodlx/ci-hub --private --source . --push
git tag v1 && git push origin v1
```

1. Settings → Actions → General → *Access* →
   "Accessible from repositories owned by the user **franciscodlx**".
2. `scripts/install-callers.sh <repo> <ruta> [--apply]` en cada repo.
3. Secrets/variables viven en cada repo.

Versionado igual que en el hub de fcodvlpr: tag `v1` móvil, `v2` para cambios
incompatibles, `@rama` para probar. Mapa completo: [`../README.md`](../README.md).
