<p align="center">
  <img src="./icon.svg" alt="JupyterLab GPU" width="64" height="64">
</p>

<h1 align="center">NoctNode JupyterLab GPU</h1>

<p align="center">在浏览器笔记本里运行 PyTorch 实验、查看显存占用并绘图，入门示例不需要下载模型。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `4.7.0-py312-cuda13.2-r2` |
| 运行平台 | Ubuntu 24.04 · x86-64 · GPU |
| CUDA 工具链 | 完整 CUDA Toolkit 13.2.1（含 `/usr/local/cuda/bin/nvcc`） · NVIDIA R595+ |
| 笔记本 | JupyterLab 4.7.0 · Python 3.12 |
| 框架与分析 | PyTorch 2.15.0 · torchvision 0.29.2 · pandas 3.1.2 · Matplotlib 3.11.2 |

镜像包含**完整 CUDA Toolkit 与 `nvcc`**、GCC/G++ 以及 Git、`curl`、`wget`、`tmux`、Vim、nano、`jq`、`htop`、`nvtop` 等常用工具；数据集与模型权重需自备。

创建实例时选择 **GPU** 套餐，在「预装环境与应用」中选择 **JupyterLab GPU**，核对上表中的版本。实例运行后，打开网页终端或通过 SSH 登录。

## 启动 JupyterLab

```bash
cd /home/work
jupyter lab --no-browser --ip=127.0.0.1 --port=8888
```

## 在自己的电脑上打开页面

保持服务运行。在**自己电脑**上另开终端，复制实例详情里的 SSH 命令，在 `ssh` 后插入 `-N -L 127.0.0.1:8888:127.0.0.1:8888`，保留原来的登录名、地址和 SSH 端口。执行后不要关闭这个终端，在浏览器访问 `127.0.0.1:8888`。

用启动时显示的令牌登录，请勿与他人分享。在启动页选择 **Notebook → Python 3**。

## 用 GPU 计算，再绘制结果

把下面的代码粘贴到单元格，按 **Shift + Enter**。示例在 GPU 上计算正弦曲线，再传回 CPU 绘图。

```python
import torch
from matplotlib import pyplot as plt

assert torch.cuda.is_available(), "CUDA unavailable"
x = torch.linspace(0, 6.28, 1024, device="cuda")
y = torch.sin(x)
print(torch.cuda.get_device_name(0), y.device)
print("Allocated bytes:", torch.cuda.memory_allocated())
plt.plot(x.cpu(), y.cpu())
plt.savefig("/home/work/sine.png")
plt.show()
```

应看到显卡名称、`cuda:0`、已分配显存字节数和一条正弦曲线，图片保存在 `/home/work/sine.png`。

## 常见问题

**笔记本里找不到 GPU？** 切换到自带的 Python 3 内核，运行 `torch.cuda.device_count()` 查看可见显卡数量。

**需要安装额外 Python 依赖？** 系统 Python 保留 `externally-managed-environment` 保护。在 `/home/work` 下执行 `python -m venv --system-site-packages .venv && source .venv/bin/activate` 复用预装库后装包；若需在笔记本中使用，可执行 `python -m ipykernel install --user --name project` 注册内核。

**找不到登录令牌或想释放显存？** 在另一终端执行 `jupyter server list` 查看令牌；保存笔记本后重启内核即可释放显存。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
