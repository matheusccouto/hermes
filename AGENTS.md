# Hermes Infra

## Constraints
- Never remove `prevent_destroy = true` or `ignore_changes` on `hostinger_vps.hermes` without explicit user confirmation (existing VPS adopted via `import`).
- Never add container-redeploy steps to `deploy-infra.yml` or wipe persistent volumes (`docker compose down -v`, `docker volume prune`, `rm -rf` on mounted data/workspace dirs).
- Never destroy or reinstall the VPS.
- When editing VPS configs, back up to `<file>.bak` first and delete `*.bak` after verifying Hermes is healthy.

## Verification
- Terraform: `cd infra && terraform fmt -check && terraform validate`
- `opencode.json` runs `hostinger-vps-mcp` (`@hostinger/mcp`), which requires **Node.js 24+** and `HOSTINGER_API_TOKEN`.

## Pointers
- Ops skills: `.agents/skills/fix/SKILL.md`, `.agents/skills/maintenance/SKILL.md`
- Secrets, variables, and VPS import: `README.md`
