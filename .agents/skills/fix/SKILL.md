---
name: fix
description: Diagnose and recover the Hermes Agent on the Hostinger VPS via SSH and Hostinger MCP. Use when Hermes is down, unhealthy, or unreachable.
---

Diagnose and recover the Hermes Agent on the Hostinger VPS.

## Access
- **SSH**: `ssh -o BatchMode=yes -o ConnectTimeout=15 -o StrictHostKeyChecking=accept-new "${SSH_USER:-root}@$VPS_IP" "<cmd>"`
- **Hostinger MCP (`hostinger-vps`)**: Check VPS power/metrics/firewall, or start/reboot if SSH is unreachable.

## Hard Guardrails
- NEVER destroy, cancel, reset, or OS-reinstall the VPS.
- NEVER wipe persistent volumes (`docker compose down -v`, `docker volume prune`, `rm -rf` on mounted data/workspace dirs).
- NEVER edit files in this Git repo.
- NEVER print secrets, tokens, `.env` values, or keys.
- Back up any edited VPS config to `<file>.bak`; delete your `*.bak` files after verifying Hermes is healthy.

## Steps
1. Test SSH. If unreachable, inspect/start/reboot via `hostinger-vps` MCP, then retry SSH.
2. Inspect host & containers (`docker ps -a`, Hermes logs, `df -h`, `free -h`). Discover container name, Compose dir, and mounts dynamically.
3. Apply the minimal non-destructive fix.
4. Verify Hermes is healthy from container state/logs and delete temporary `*.bak` files.

## Output
Write a concise Markdown report to `$GITHUB_STEP_SUMMARY` (and print it):
- **Status**: Recovered | Partially Recovered | Still Down
- **Root Cause**: 1–2 sentences
- **Actions**: bulleted fixes
- **Verification**: container state + key log proof
- **Follow-ups**: manual actions or `None`
