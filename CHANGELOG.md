# Changelog

All notable changes to this project are documented here.
Format based on Keep a Changelog, versioning follows SemVer.

## [Unreleased]

### Added
- Initial repository structure, project docs, pre-commit and CI configuration.
- Vagrant lab skeleton (core, server1, server2, attacker; client-net and mgmt-net) and Ansible `base` role.
- Ansible `firewall` role: nftables base ruleset in table `inet filter`.
- Schema of the agent-owned table `inet security_monitor` (blocked and allow sets) in `agent/firewall/security_monitor.nft`.
