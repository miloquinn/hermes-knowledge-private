# ~/work 目录索引

> 源文件：`/Users/xiaoyuan/work/工作区目录索引.md`（由 Syncthing 多端同步）
> 本文件为 HermesKnowledge 本地引用版本，内容以源文件为准。

## 快速总览

| 路径 | 类型 | 作用 |
| --- | --- | --- |
| `Origo-Reader/` | 主项目 | 阅读器，Flutter 主应用 + iOS + Rust 阅读内核 |
| `VPS-Server/` | 主项目 | `xxread.top` 全栈站点、运维资料、服务器盘点 |
| `agriculture/` | 主项目 | HarmonyOS ArkUI 智慧农业大屏 |
| `booster_train/` | 主项目 | A100 训练相关（与 `/home/user/xwt/booster_train` 协同） |
| `LifeRPG/` | 工具 | LifeRPG 人生游戏化 |
| `smart_screen/` | 工具 | 智能屏幕相关 |
| `cloudflare_temp_email/` | 工具 | Cloudflare 临时邮箱 |
| `cliproxyapi-v6.9.16/` | 工具 | Cliproxy API |
| `qiushi-skill/` | 工具 | 求是技能 |
| `qy-robot.cn/` | 工具 | 晴天机器人 |
| `readest/` | 工具 | 阅读相关 |
| `github-scout/` | 工具 | GitHub 搜索 |
| `K1/` / `K1 Control/` | 工具 | K1 控制相关 |
| `HomeWork/` | 工具 | 作业相关 |
| `me/` | 工具 | 个人工具 |
| `meedu/` | 工具 | 慕课相关 |
| `hyperframes-demo/` | 工具 | Hyperframes demo |
| `harmony/` | 工具 | Harmony 相关 |
| `new-api-full-20260325/` | 快照 | 旧金山 VPS 上 new-api 源码快照 |
| `output/` | 产物 | Playwright 检查结果等输出 |
| `注册机/` | 工具 | 注册机相关 |
| `微信读书.app/` | 应用 | 微信读书 macOS 应用 |

## 建议先看哪里

| 目标 | 目录 |
| --- | --- |
| 阅读器产品与阅读内核 | `Origo-Reader/OpenReading/`、`Origo-Reader/app/iOS/`、`Origo-Reader/rust/` |
| `xxread.top` 主站和后台 | `VPS-Server/web/`、`VPS-Server/server/`、`VPS-Server/api/` |
| 服务器现状与部署 | `VPS-Server/server-info/`、`VPS-Server/docs/reference/`、`VPS-Server/ops/` |
| HarmonyOS 农业大屏 | `agriculture/entry/src/main/ets/` |
| `new-api` 改源码 | `new-api-full-20260325/source/new-api/` |
| `new-api` 看线上现状 | `new-api-full-20260325/server-data/` |

## Origo Reader 源码结构

- `OpenReading/lib/` — Flutter 主业务代码
- `OpenReading/lib/reader_core/` — 自研阅读核心（解析/分页/渲染/选区/存储）
- `OpenReading/lib/services/` — 业务服务层（AI/书籍/书库/同步/TTS）
- `OpenReading/lib/pages/` — 页面层
- `OpenReading/app/iOS/` — 原生 iOS 工程
- `OpenReading/rust/` — Rust 阅读内核
- `OpenReading/docs/` — 架构规范文档

## VPS-Server 结构

- `web/` — 前端
- `server/` — 后端服务
- `api/` — API 层
- `server-info/` — 服务器盘点信息
- `docs/reference/` — 参考文档
- `ops/` — 运维脚本
