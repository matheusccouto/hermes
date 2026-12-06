---
name: maintenance
description: Run weekly non-destructive health checks and safe cleanup on the Hostinger VPS hosting Hermes Agent.
---

Run weekly non-destructive maintenance on the Hostinger VPS hosting Hermes Agent.

## Access
- **SSH**: `ssh -o BatchMode=yes -o ConnectTimeout=15 -o StrictHostKeyChecking=accept-new "${SSH_USER:-root}@$VPS_IP" "<cmd>"`
- **Hostinger MCP (`hostinger-vps`)**: Inspect VPS status, metrics, or backups if needed.

## Hard Guardrails
- NEVER destroy, cancel, reset, or OS-reinstall the VPS.
- NEVER wipe persistent volumes (`docker compose down -v`, `docker volume prune`, `rm -rf` on mounted data/workspace dirs).
- NEVER edit files in this Git repo.
- NEVER print secrets, tokens, `.env` values, or keys.
- Back up any edited VPS config to `<file>.bak`; delete your `*.bak` files after verifying Hermes is healthy.

## Steps
1. Snapshot host & Hermes health: uptime, `free -h`, `df -h`, `docker ps -a`, recent Hermes log errors.
2. Safe cleanup: `docker image prune -f`, `docker builder prune -f`, `journalctl --vacuum-time=14d` (never prune volumes).
3. Check OS updates (`apt-get update`, upgradable count, `/var/run/reboot-required`). Do not run disruptive upgrades.
4. Verify Hermes is healthy and delete any temporary `*.bak` files.

## Output
Write a concise Markdown report to `$GITHUB_STEP_SUMMARY` (and print it):
- **Status**: Healthy | Attention Needed
- **Snapshot**: uptime, disk before/after, memory, container state
- **Actions**: bulleted cleanup performed
- **Follow-ups**: warnings or `None`
