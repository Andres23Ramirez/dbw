# Workflow: define-deployment

## Purpose

Document deploy/distribution targets and environment baseline for the active `initiative_kind` profile (e.g. Fly.io + Vercel for `web_app`, EAS/stores for `mobile_app`, releases for `desktop_app`, or package registries such as npm/PyPI/crates for `cli_tool` / `library_sdk`).

## Steps

1. Fill [`engineering/deployment.md`](../../engineering/deployment.md): envs, secrets, preview strategy, CI hooks.
2. Do not invent cloud accounts or credentials.
3. Human confirm.

## Next

[validate-dap.md](validate-dap.md)
