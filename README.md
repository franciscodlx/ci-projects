# ci-projects (franciscodlx)

CI/CD centralizado de los repos personales de **github.com/franciscodlx**. Los repos
de app solo guardan *stubs* que llaman a los workflows reutilizables de aquí.

## Workflows reutilizables

| Workflow | Qué hace |
|---|---|
| `laravel-ci.yml` | quality, advisory, tests en matriz PHP, Postgres/Redis opcionales |
| `node-ci.yml` | detecta npm/pnpm/yarn, instala, corre comandos |
| `terraform.yml` | `validate` / `plan` / `apply` (soporta `binary: tofu`) |
| `cloudflare-workers-deploy.yml` | build + deploy a Workers (OpenNext) |
| `secret-scan.yml` | gitleaks v3 sobre todo el historial (versión fija) |
| `rust-ci.yml` | toolchain fijado + comandos, cargo-deny, cargo-fuzz (nightly fijado) e imagen Docker con comandos propios |
| `deno-ci.yml` | check/lint/test de Deno (Supabase Edge Functions) |
| `flutter-ci.yml` | format/analyze/test + build Android/iOS por ejemplo |
| `rn-native-build.yml` | build nativo RN: Gradle (Android) y xcodebuild (iOS) por app |
| `vozcadia-ci-cd.yml` | **específico**: checks + deploy SSH sobre Cloudflare Access de Vozcadia |
| `hub-lint.yml` | actionlint de este repo |

`laravel-ci`, `node-ci`, `terraform` y `secret-scan` son **idénticos** a los de
`fcodvlpr/ci-projects`. Si cambias uno, cópialo al otro hub (ver ruta de mejora, etapa 4).

## Stubs por repo (`callers/`)

| Repo | Local | Stubs | Estado |
|---|---|---|---|
| challenge_laravel_react | laravel/challenge_laravel | `ci.yml` | **nuevo**, allow-failure |
| gestopago-api | laravel/gestopago-api | `ci.yml` | **nuevo**, allow-failure (Postgres + cobertura ≥90 %); reemplaza a wsgestopago |
| infra | infra/franciscodlx | `tofu.yml` | **nuevo**, solo validate (estado aún local) |
| voicify-note | muse/voicify-note | `ci.yml` | migra 1:1 |
| imagify-studio | muse/imagify-studio | `ci.yml` | migra 1:1 |
| lensify-vision | muse/lensify-vision | `ci.yml` | migra 1:1 (app + Edge Functions Deno) |
| vozcadia | laravel/vozcadia/Install | `ci-cd.yml` | migra 1:1 (checks + deploy a producción) |
| gravity | web/react/gravity | `ci.yml` | **nuevo**, allow-failure |
| articles-management | web/react/articles-management | `ci.yml` | **nuevo**, allow-failure |
| portafolio | web/react/portfolio | `ci.yml` | **nuevo** (main + develop); deploy opcional con `CF_DEPLOY=true` |
| fieldvision | apps/rn/fieldvision-build | `ci.yml` | **nuevo**, allow-failure (antes en fcodvlpr) |
| lexia | apps/rn/lexia | `ci.yml` | **nuevo**, allow-failure (antes en GitLab) |
| rn-social-login | apps/social-login/rn-social-login | `ci.yml` | migra 1:1 (checks + 9 apps Android/iOS) |
| flutter_social_login | apps/social-login/flutter_social_login | `ci.yml` | migra 1:1 (checks + 9 ejemplos Android/iOS) |
| agent-sandbox | ai/agent-sandbox | `ci.yml` | **nuevo**, allow-failure (Rust: calidad, cargo-deny, fuzz 60 s por PR y 30 min semanal, imagen endurecida + seccomp) |
| arranca | hackathon/arranca | `ci.yml` | **nuevo**, allow-failure (pnpm check + cobertura, Playwright + axe en simulador, imagen Docker, gitleaks) |
| prende | hackathon/prende | `ci.yml` | **nuevo**, allow-failure (pnpm check + cobertura + shellcheck, Playwright + axe en simulador, imagen endurecida con smoke, gitleaks) |
| telon | hackathon/telon | `ci.yml` | **nuevo**, allow-failure (Laravel: Pint + PHPStan 8 + Pest con gate de evals; web: tsc + Vitest; Playwright + axe con Reverb en simulador; imagen FrankenPHP; gitleaks) |
| cuadra | hackathon/cuadra | `ci.yml` | **nuevo**, allow-failure (Laravel: Pint + PHPStan 8 + Pest con gate de evals del agente; web: tsc + Vitest; Playwright + axe con Reverb en simulador; imagen FrankenPHP + preflight que rechaza live sin llaves; gitleaks) |
| mandado | hackathon/mandado | `ci.yml` | **nuevo**, allow-failure (pnpm check con gate de evals del agente + cobertura + shellcheck, Playwright + axe en simulador con micrófono falso, imagen endurecida con smoke y nota de voz, gitleaks) |
| voice-agent | ai/voice-agent | `ci.yml` | **nuevo**, allow-failure (pnpm check de servidor, web, paquetes y app RN + cobertura; imagen con smoke: rechazo sin config segura, robot WebRTC por UDP y solo por TURN, drenado; gitleaks) |
| hablo | hackathon/hablo | `ci.yml` | **nuevo**, allow-failure (pnpm check + cobertura + shellcheck, Playwright + axe en la red telefónica simulada con el cerebro de reglas, imagen endurecida con negativas de producción + misión completa + drenado, gitleaks) |

Fuera del hub: 7 repos remotos sin clon local ni CI y sin actividad desde 2020-2023
(blog_protec, challenge_nexu, cpanel, facturacion, tesoreriastp, ticketsgasolinerasbp,
wsgestopago).

## Puesta en marcha

```bash
cd ~/Dev/ci/github-franciscodlx
# el repo ya existe y main ya está pusheado (2026-11-19); falta el tag
git push origin main && git tag v1 && git push origin v1
```

1. El hub debe ser **público**: casi todos los repos que lo usan son públicos y GitHub no deja que
   un repo público llame a un reusable de un repo privado (falla con «workflow was not found»,
   aunque *Access* esté habilitado). Aquí no va ningún secreto ni dato de servidores.
2. `scripts/install-callers.sh <repo> <ruta> [--apply]` en cada repo.
3. Secrets/variables viven en cada repo.

Versionado igual que en el hub de fcodvlpr: tag `v1` móvil, `v2` para cambios
incompatibles, `@rama` para probar. Mapa completo: [`../README.md`](../README.md).
