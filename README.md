# obscure-server

**Security Monitor** — a lightweight, self-hosted system for detecting and responding to network attacks in small networks, with control from an Android app.

> Status: early development (Phase 0). See [docs/02_ROADMAP.md](docs/02_ROADMAP.md).

## Why

Small networks (offices, labs, teaching environments) have no SOC and cannot afford enterprise tooling. Attacks such as port scans, brute force and web probes are noticed late and handled manually. obscure-server detects them, reacts under explicit policies, and notifies the administrator on their phone.

## How it works

```
 attacker ──► [ agent on host ] ──events──► [ core (FastAPI) ] ──push──► [ Android app ]
                   ▲                              │
                   └──── polls approved actions ──┘
```

- **Agent** detects scans, brute force and honeypot hits on a protected host, and executes only whitelisted actions (nftables rules, interface isolation).
- **Core** stores events, evaluates YAML policies (auto / confirm / dry-run, with an allowlist), keeps an audit log and sends push notifications.
- **Android app** shows events and hosts, and lets an operator approve or reject actions.
- **Lab** is fully reproducible with Vagrant and Ansible.

## Repository layout

| Path | Purpose |
|---|---|
| `core/` | FastAPI server |
| `agent/` | host agent and detectors |
| `android/` | Kotlin / Jetpack Compose app |
| `infra/` | Vagrant and Ansible lab |
| `attacks/` | reproducible attack scenarios for the lab only |
| `docs/` | product canon, architecture, rules, roadmap |

## Getting started

Not available yet. The lab (`make up`) arrives in Phase 1.

For contributors:

```bash
pip install pre-commit
pre-commit install
```

## Security

Never commit secrets (`.env`, `google-services.json`, service account files). Attack scripts are for your own isolated lab only.

## License

MIT, see [LICENSE](LICENSE).
