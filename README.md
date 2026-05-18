# Hermes Knowledge Private

Private shared knowledge base for Hermes agents across the user's machines.
Synced via SyncThing across multiple Macs.

## Structure

```
HermesKnowledge/
├── bin/         # Scripts & tooling
├── docs/        # Documentation
├── machines/    # Machine inventory & configs (hostnames, IPs, SSH access)
├── profile/     # User profiles & preferences
├── secrets/    # Sensitive data (API keys, passwords — encrypted or local-only)
├── services/    # Service endpoints, self-hosted infra, configs
├── status/      # System/service health snapshots
└── .stfolder/   # SyncThing sync marker
```

## Rules

- Store durable preferences, machine inventory, service endpoints, and status snapshots.
- Do **not** commit plaintext passwords, API keys, tokens, cookies, private SSH keys, or recovery codes.
- Put encrypted secrets only under `secrets/*.enc.yaml` if/when encryption is configured.
- Machine-specific temporary state should stay local unless it helps cross-machine coordination.
- **No commit** unless explicitly needed — prefer SyncThing to keep this vault in sync across machines.
