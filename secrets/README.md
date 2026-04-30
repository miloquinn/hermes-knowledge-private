# Secrets Policy

Do not commit plaintext secrets here.

Allowed:
- `secrets.example.yaml` with placeholders
- `*.enc.yaml` encrypted with age/sops after encryption is configured

Forbidden:
- SSH passwords
- private keys
- API keys / tokens
- cookies
