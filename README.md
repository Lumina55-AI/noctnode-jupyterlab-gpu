<p align="center">
  <img src="./icon.svg" alt="JupyterLab GPU" width="64" height="64">
</p>

<h1 align="center">NoctNode JupyterLab GPU</h1>

<p align="center">Run PyTorch experiments in a browser notebook, inspect GPU memory, and plot results with no model download required for the starter check.</p>

| Environment | Details |
| --- | --- |
| Version | `4.7.0-py312-cuda13.2-r2` |
| Platform | Ubuntu 24.04 · x86-64 · GPU |
| CUDA Toolkit | Full CUDA Toolkit 13.2.1 (`nvcc` in `/usr/local/cuda/bin`) · NVIDIA R595+ |
| Notebook | JupyterLab 4.7.0 · Python 3.12 |
| Frameworks | PyTorch 2.15.0 · torchvision 0.29.2 · pandas 3.1.2 · Matplotlib 3.11.2 |

Includes the **full CUDA Toolkit and `nvcc`**, GCC/G++, and standard shell utilities (`git`, `curl`, `wget`, `tmux`, `vim`, `nano`, `jq`, `htop`, `nvtop`). Bring your own datasets and model weights.

Choose a **GPU** plan. Under **Preinstalled environment**, select **JupyterLab GPU** and check the version shown above. Once the instance is running, open the web terminal or connect over SSH.

## Start JupyterLab

```bash
cd /home/work
jupyter lab --no-browser --ip=127.0.0.1 --port=8888
```

## Open the page from your computer

Keep the server running. Open a new terminal on **your own computer**, copy the instance's SSH command, insert `-N -L 127.0.0.1:8888:127.0.0.1:8888` after `ssh`, and keep the user, host, and port unchanged. Leave that terminal open and visit `127.0.0.1:8888`.

Paste the token printed at startup (do not share it) and choose **Notebook → Python 3**.

## Compute on the GPU and plot the result

Paste the code below into a cell and press **Shift + Enter**. It computes a sine wave on the GPU and copies the result to the CPU for plotting.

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

Expect the GPU name, `cuda:0`, allocated memory bytes, and a sine plot saved as `/home/work/sine.png`.

## Troubleshooting

**GPU not visible inside the notebook?** Switch to the default Python 3 kernel and run `torch.cuda.device_count()`.

**Need extra Python libraries?** System Python keeps `externally-managed-environment` protection. Create a virtual environment in `/home/work` with `python -m venv --system-site-packages .venv && source .venv/bin/activate`, install packages with `python -m pip install`, and register it with `python -m ipykernel install --user --name project` if you want it as a notebook kernel.

**Lost the login token or need to free VRAM?** Run `jupyter server list` in another terminal to view the token. Save your notebook and restart the kernel to release GPU memory.

> Save your work in `/home/work` and back it up outside the instance before destroying it. Closing the terminal leaves the instance running and billable.
