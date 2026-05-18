# Hermes Model Configuration

## Current Primary Model (all machines)
- **Provider:** MiniMax (minimax-cn)
- **Model:** MiniMax-M2.7
- **Base URL:** https://api.minimaxi.com/anthropic
- **Context Length:** 204,800 tokens
- **Max Tokens:** 131,072

## Fallback Model
- **Trigger conditions:** 429 (rate limit), 529 (overload), 503 (service error), connection failures
- Fallback config stored in each machine's `~/.hermes/config.yaml` under `fallback_providers`

## Legacy / Archived Configs
> 以下为旧版配置，仅作参考保留

### Xiaomi MiMo Token Plan (deprecated)
- Provider: Anthropic (via Xiaomi MiMo token-plan)
- Model: mimo-v2.5-pro
- Base URL: https://token-plan-cn.xiaomimino.com/anthropic

### DeepSeek Fallback (deprecated)
- Provider: Anthropic (DeepSeek API)
- Model: deepseek-v4-pro (alt: deepseek-v4-flash)
- Base URL: https://api.deepseek.com/anthropic

> ⚠️ API Keys live in `~/.hermes/config.yaml` on each machine. Do NOT commit keys to this repo.
