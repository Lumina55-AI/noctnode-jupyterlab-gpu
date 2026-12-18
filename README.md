<p align="center">
  <img src="./icon.svg" alt="JupyterLab GPU" width="64" height="64">
</p>

<h1 align="center">NoctNode JupyterLab GPU</h1>

<p align="center">Run PyTorch experiments in a browser notebook, measure GPU memory and plot results without downloading a model.</p>

| Environment | Details |
| --- | --- |
| Version | `4.7.0-py312-cuda13.2-r1` |
| Platform | Ubuntu 24.04 · x86-64 · GPU |
| GPU runtime | CUDA 13.2 · NVIDIA R595+ |
| Notebook | JupyterLab 4.7.0 · Python 3.12 |
| Runtime | PyTorch 2.15.0 · torchvision 0.29.2 |
| Data | pandas 3.1.2 · Matplotlib 3.11.2 |

Choose a **GPU** plan. Under **Preinstalled environment**, select **JupyterLab GPU** and check the version above. Open the web terminal or connect over SSH when the instance is running.

## Start JupyterLab

```bash
cd /home/work
jupyter lab --no-browser --ip=127.0.0.1 --port=8888
```

## Open the app on your computer

Keep the service running. In a separate **local** terminal, copy the SSH command from the instance details and insert `-N -L 127.0.0.1:8888:127.0.0.1:8888` immediately after `ssh`. Keep the original login, host and SSH port. Leave that terminal open and visit `127.0.0.1:8888` in your browser.

Use the token from the startup output to sign in. Keep it private. Open **Notebook → Python 3** from the launcher.

## Compute on the GPU, then plot the result

Paste this into a cell and press **Shift + Enter**. The data stays on the GPU until it is copied to the CPU for plotting.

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

Look for the GPU name, `cuda:0`, allocated bytes and a sine wave. Save the notebook next to `sine.png` on the data disk.

## Troubleshooting

**No GPU in the notebook?** Select the included Python 3 kernel. Run `torch.cuda.device_count()` to check how many GPUs it sees.

**Forgot the sign-in token?** In another instance terminal, run `jupyter server list`. To release tensors kept by the notebook, save your work and restart its kernel.

> Keep your files in `/home/work` and back them up outside the instance before destroying it. Closing a terminal does not stop billing for a running instance.
