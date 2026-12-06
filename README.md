# Hermes Infra

Non-destructive Terraform (`infra/`) and OpenCode ops automation for the Hostinger VPS hosting Hermes Agent.

- **Fix** (`fix.yml`): Manual (`workflow_dispatch`) OpenCode agent to diagnose and recover Hermes via SSH + Hostinger MCP (`.agents/skills/fix/SKILL.md`).
- **Maintenance** (`maintenance.yml`): Weekly scheduled (`06:06 UTC` / `03:06 BRT` Sundays) OpenCode health check and safe cleanup (`.agents/skills/maintenance/SKILL.md`).
- **Deploy Infrastructure** (`deploy-infra.yml`): HCP Terraform `plan` + `apply` on `infra/**` changes.

## Setup

### 1. GitHub `production` Environment Secrets
**Settings → Environments → `production`**:

| Secret | Source |
|---|---|
| `HOSTINGER_API_TOKEN` | [hpanel.hostinger.com/api](https://hpanel.hostinger.com/api) — raw token only, after `Authorization: Bearer` |
| `OPENCODE_API_KEY` | [opencode.ai/console/account](https://opencode.ai/console/account) |
| `TF_CLOUD_API_TOKEN` | [app.terraform.io/app/settings/tokens](https://app.terraform.io/app/settings/tokens) — **User API token** |
| `SSH_PRIVATE_KEY` | Private SSH key authorized on the VPS |
| `VPS_IP` | Hostinger VPS IPv4 address |

### 2. GitHub Repository Variables
**Settings → Secrets and variables → Actions → Variables**:
- `OPENCODE_MODEL` (required): Active OpenCode Go model ID (e.g. `opencode-go/kimi-k3.1-pro`).
- `SSH_USER` (optional): Defaults to `root`.

### 3. Codespaces Secrets (optional, for local MCP/CLI)
Add `HOSTINGER_API_TOKEN` (and optionally `OPENCODE_API_KEY`, `TF_CLOUD_API_TOKEN`) under **GitHub Account → Codespaces → Secrets**.

### 4. HCP Terraform Workspace (`matheusccouto` / `hermes`)
Set **Auto apply** enabled (remote execution mode), and add workspace variables: `hostinger_api_token` (sensitive), `ssh_public_key`, and optional `ssh_key_name` (default `hermes`).

## One-Time VPS Import
1. Fetch VPS ID:
   ```bash
   curl -s -H "Authorization: Bearer $HOSTINGER_API_TOKEN" https://developers.hostinger.com/api/vps/v1/virtual-machines | jq '.[] | {id, hostname, ipv4}'
   ```
2. Copy `infra/imports.tf.example` to `infra/imports.tf`, fill in `VPS_ID`, and apply (verify `0 to destroy`).
3. Delete `infra/imports.tf`.
