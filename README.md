# tatara-observability

Observability-as-code for the [tatara](https://github.com/szymonrychu) platform: Grafana
dashboards applied by terraform on merge. Tatara is retired, so this repo no longer manages
any alert rules.

## CI

GitHub Actions:
- `.github/workflows/apply.yml`: PR -> `terraform plan` (sticky comment); merge to `main` ->
  `terraform apply` of the dashboards into the Grafana `Tatara` folder.
- `.github/workflows/alert-rules-lint.yml`: dashboard lints (`scripts/lint_alert_rules.py`,
  metric and label provenance; no secrets). See [`CONVENTIONS.md`](CONVENTIONS.md).

Required GitHub Actions secrets (terraform job only): `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`
(S3 state), `TF_VAR_GRAFANA_API_KEY` (Grafana Editor SA token), `TF_VAR_GRAFANA_URL`.

## Boundary

Contact points + the `system=tatara` notification policy live in `infra/terraform/grafana`
(global homelab routing). This repo owns only the `Tatara` folder + its dashboards. See `docs/superpowers/specs/2026-06-25-tatara-observability-migration-design.md` in
the `tatara` repo.
