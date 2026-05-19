# Unitree RL Gym — A100 部署与训练指南

## 环境概况

- **服务器**：A100 (192.168.2.244 / 100.105.210.47)
- **用户**：user / 密码 wdkja100
- **代码路径**：~/xwt/unitree_rl_gym/

## 已就绪环境

`unitree-rl` conda 环境（base activate 后 `conda activate unitree-rl`）包含：

| 依赖 | 版本 |
|---|---|
| torch | 2.4.1 |
| mujoco | 3.2.3 |
| isaacgym | 1.0rc4 |
| rsl_rl | 已安装 |
| numpy | 1.20.0 |

## 支持的机器人

go2 / g1 / h1 / h1_2

## 训练命令

```bash
source ~/anaconda3/etc/profile.d/conda.sh
conda activate unitree-rl
cd ~/xwt/unitree_rl_gym
python legged_gym/scripts/train.py --task=go2
```

参数：
- `--task`：go2 / g1 / h1 / h1_2
- `--headless`：无图形界面（效率更高）
- `--num_envs`：并行环境数
- `--max_iterations`：最大迭代次数
- `--sim_device`：仿真设备，默认 cuda:0
- `--rl_device`：RL设备，默认 cuda:0

默认输出：`logs/<experiment_name>/<date_time>_<run_name>/model_<iteration>.pt`

## Play（回放/导出网络）

```bash
python legged_gym/scripts/play.py --task=go2
```

导出的网络保存在：`logs/<experiment_name>/exported/policies/policy_1.pt`

## 查看仿真

### 方案 A：VNC（实时看）
在 A100 上启动 VNC server，本地用 VNC viewer 连接。图形界面在 A100 的 DISPLAY 上。

### 方案 B：录视频后下载
play.py 默认不开 GUI；如需录视频参考官方文档的 video 参数。

### 方案 C：Sim2Sim（Mujoco）
```bash
python deploy/deploy_mujoco/deploy_mujoco.py g1.yaml
```
无需 IsaacGym，纯 Mujoco 仿真，配置简单，适合快速验证。

## IsaacGym 安装路径

```
~/isaacgym/python
```
 IsaacGym 环境变量默认已配置好（无需额外设置）。

## 已知问题

- A100 访问 GitHub TLS 有问题（克隆代码需在本地 Mac 操作后 scp 过去）
- IsaacLab headless 渲染需要额外配置（GLX/EGL），如需在 IsaacLab 上跑另需处理
- GPU 0 占用 5001MiB（其他任务），训练注意用 `--sim_device cuda:1 --rl_device cuda:1`

## 相关文档

- 官方 README：https://github.com/unitreerobotics/unitree_rl_gym/blob/main/README_zh.md
- 安装指南：https://github.com/unitreerobotics/unitree_rl_gym/blob/main/doc/setup_zh.md
