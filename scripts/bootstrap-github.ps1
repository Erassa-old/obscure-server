# One-time setup of Milestones and Issues. Run from the repo root after `gh repo create`.
# Requires: gh auth login
$ErrorActionPreference = "Stop"

$milestones = @(
  "Phase 0 - Repository foundation",
  "Phase 1 - Reproducible lab",
  "Phase 2 - Core (FastAPI)",
  "Phase 3 - Agent and detection (v0.1.0)",
  "Phase 4 - Response engine",
  "Phase 5 - Clients",
  "Phase 6 - Release (v1.0.0)"
)
foreach ($m in $milestones) {
  gh api 'repos/{owner}/{repo}/milestones' -f "title=$m" | Out-Null
  Write-Host "Milestone: $m"
}

$issues = @(
  @("Phase 0 - Repository foundation", "Run pre-commit autoupdate and verify hooks"),
  @("Phase 0 - Repository foundation", "Verify CI (lint and secret scan) passes on main"),
  @("Phase 0 - Repository foundation", "Finalize README and LICENSE (decisions N6, N7)"),

  @("Phase 1 - Reproducible lab", "Vagrantfile: 3 hosts, 2 networks"),
  @("Phase 1 - Reproducible lab", "Ansible role: base"),
  @("Phase 1 - Reproducible lab", "Ansible role: firewall (nftables)"),
  @("Phase 1 - Reproducible lab", "Ansible role: fail2ban"),
  @("Phase 1 - Reproducible lab", "Ansible role: hardening (sysctl, limits, unattended-upgrades)"),
  @("Phase 1 - Reproducible lab", "Ansible role: ssh"),
  @("Phase 1 - Reproducible lab", "Makefile: up, down, reset"),

  @("Phase 2 - Core (FastAPI)", "Core skeleton: FastAPI, settings, Alembic"),
  @("Phase 2 - Core (FastAPI)", "Models: Event, Agent, Host, Policy, ActionLog, AuditLog, User, Device"),
  @("Phase 2 - Core (FastAPI)", "Auth: agent API keys (hashed)"),
  @("Phase 2 - Core (FastAPI)", "Auth: admin JWT and roles"),
  @("Phase 2 - Core (FastAPI)", "Events endpoints (POST and GET /v1/events) with tests"),
  @("Phase 2 - Core (FastAPI)", "CI: pytest for core"),

  @("Phase 3 - Agent and detection (v0.1.0)", "Agent skeleton: registration, heartbeat, polling"),
  @("Phase 3 - Agent and detection (v0.1.0)", "Detector: port scan"),
  @("Phase 3 - Agent and detection (v0.1.0)", "Detector: brute force"),
  @("Phase 3 - Agent and detection (v0.1.0)", "Honeypot: SSH"),
  @("Phase 3 - Agent and detection (v0.1.0)", "Honeypot: HTTP"),
  @("Phase 3 - Agent and detection (v0.1.0)", "Suricata EVE JSON ingest"),
  @("Phase 3 - Agent and detection (v0.1.0)", "attacks/: scenarios and automated tests"),
  @("Phase 3 - Agent and detection (v0.1.0)", "Release v0.1.0"),

  @("Phase 4 - Response engine", "Policy engine (YAML)"),
  @("Phase 4 - Response engine", "Allowlist enforcement"),
  @("Phase 4 - Response engine", "Modes: auto, confirm, dry-run"),
  @("Phase 4 - Response engine", "Actions: quarantine, isolate, snapshot, restore"),
  @("Phase 4 - Response engine", "Audit log and rollback"),

  @("Phase 5 - Clients", "Android: settings and QR pairing"),
  @("Phase 5 - Clients", "Android: dashboard and events"),
  @("Phase 5 - Clients", "Android: FCM HTTP v1"),
  @("Phase 5 - Clients", "Android: approve and reject actions"),
  @("Phase 5 - Clients", "Web dashboard (minimal)"),

  @("Phase 6 - Release (v1.0.0)", "Documentation, screenshots, demo video"),
  @("Phase 6 - Release (v1.0.0)", "Release v1.0.0")
)
foreach ($i in $issues) {
  gh issue create --title $i[1] --body "Part of the roadmap. See docs/02_ROADMAP.md." --milestone $i[0] | Out-Null
  Write-Host "Issue: $($i[1])"
}
