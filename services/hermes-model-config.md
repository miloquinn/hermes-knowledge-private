# Hermes Model Configuration

## Primary Model (all machines)
- **Provider:** Anthropic (via Xiaomi MiMo token-plan)
- **Model:** mimo-v2.5-pro
- **Base URL:** https://token-plan-cn.xiaomimimo.com/anthropic

## Fallback Model (air + mac-mini)
- **Provider:** Anthropic (DeepSeek API)
- **Model:** deepseek-v4-pro (alt: deepseek-v4-flash)
- **Base URL:** https://api.deepseek.com/anthropic
- **API Key:** stored in each machine's `~/.hermes/config.yaml` under `fallback_model.api_key`
- **Triggers on:** 429 (rate limit), 529 (overload), 503 (service error), connection failures

> ⚠️ Do NOT commit API keys to this repo. Keys live in `~/.hermes/config.yaml` on each machine.
