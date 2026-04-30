# Hermes Knowledge Private

Private shared knowledge base for Hermes agents across the user's machines.

## Rules

- Store durable preferences, machine inventory, service endpoints, and status snapshots.
- Do **not** commit plaintext passwords, API keys, tokens, cookies, private SSH keys, or recovery codes.
- Put encrypted secrets only under `secrets/*.enc.yaml` if/when encryption is configured.
- Machine-specific temporary state should stay local unless it helps cross-machine coordination.
