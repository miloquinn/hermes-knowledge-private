# HermesKnowledge 变更记录

## 同步策略
- Syncthing 负责多端实时同步
- Git 只做版本控制
- 每次手动 commit 时在此文件记账

---

## 变更记录

### 2026-05-18
- **A100 机器首次入库**：LAN IP 192.168.2.244，Tailscale IP 100.105.210.47，用户 user，密码 wdkja100
  - 原因：Tailscale 因 systemd 强制代理（HTTPS_PROXY=127.0.0.1:7890）连不上，已通过 `/etc/systemd/system/tailscaled.service.d/override.conf` 清除代理环境变量
- **jtop.yaml / preferences.yaml / hermes-model-config.md**：refresh 更新
- **首次同步策略确认**：Syncthing 多端同步，Git 版本控制，不使用 auto-commit cron
- **Air 检查**：确认无 auto-commit cron；删除可疑的 `server-status-watch` job（prompt 触发 ssh_backdoor 威胁模式 + delivery 失败）
- **新增 `docs/work-index.md`**：从 `~/work/工作区目录索引.md` 同步工作区索引（Origo Reader、VPS-Server、agriculture 等项目目录结构）
