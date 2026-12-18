<p align="center">
  <img src="./icon.svg" alt="JupyterLab GPU" width="64" height="64">
</p>

<h1 align="center">NoctNode JupyterLab GPU</h1>

<p align="center">在浏览器笔记本里运行 PyTorch 实验，查看显存占用并绘图，示例不需要下载模型。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `4.7.0-py312-cuda13.2-r1` |
| 运行平台 | Ubuntu 24.04 · x86-64 · GPU |
| GPU 环境 | CUDA 13.2 · NVIDIA R595+ |
| 笔记本 | JupyterLab 4.7.0 · Python 3.12 |
| 运行时 | PyTorch 2.15.0 · torchvision 0.29.2 |
| 数据分析 | pandas 3.1.2 · Matplotlib 3.11.2 |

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

把下面的代码粘贴到单元格，按 **Shift + Enter**。示例在 GPU 上计算正弦曲线，再把结果传回 CPU 绘图。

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

应看到显卡名称、`cuda:0`、已分配的显存字节数和一条正弦曲线。保存笔记本后，可在数据盘找到笔记本和 `sine.png`。

## 常见问题

**笔记本里找不到 GPU？** 切换到自带的 Python 3 内核，运行 `torch.cuda.device_count()` 查看可见显卡数量。

**找不到登录令牌？** 在实例的另一个终端执行 `jupyter server list`。想释放笔记本占用的显存时，先保存文件，再重启笔记本内核。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
