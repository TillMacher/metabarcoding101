# Miniforge installation

All tools in this tutorial are installed with **conda**. Conda creates
separate *environments*: boxes that contain a program and exactly the
versions of everything it needs, so the tools don't interfere with anything
else on your computer. We use
**[Miniforge](https://github.com/conda-forge/miniforge)**, the free and open-source
version of conda.

:::{note}
Already have Miniconda or Anaconda? The installer works with it, too. We still
recommend Miniforge: Anaconda's own package channel requires a paid license for
many larger organisations, while Miniforge only uses the free conda-forge channel.
If both are installed, the installer uses Miniforge.
:::

## 1. Download Miniforge

| System | Installer |
|--------|-----------|
| Windows | [Miniforge3-Windows-x86_64.exe](https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Windows-x86_64.exe) |
| macOS (Apple silicon, M1–M4) | [Miniforge3-MacOSX-arm64.pkg](https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-MacOSX-arm64.pkg) |
| macOS (Intel) | [Miniforge3-MacOSX-x86_64.pkg](https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-MacOSX-x86_64.pkg) |
| Linux and others | [Miniforge download page](https://github.com/conda-forge/miniforge/releases/latest) |

:::{tip}
Not sure which Mac you have? Click the Apple menu → **About This Mac**. "Chip:
Apple M…" means Apple silicon, "Processor: Intel …" means Intel.
:::

## 2. Install it

Double-click the downloaded file and follow the instructions. **Keep the
default settings.**

## 3. Open a conda terminal

You will use this terminal to start all tools.

Windows
: Open the start menu, search for **Miniforge Prompt** and open it. Don't use the normal "Command Prompt".

macOS
: Open the **Terminal** app (e.g. via Spotlight: `Cmd` + `Space`, type "Terminal").

Linux
: Open a new terminal window.

You should see `(base)` at the start of the line. This means conda is active.

:::{note}
No `(base)` on macOS or Linux? Run this once and open a new terminal (adjust the
path if you installed Miniforge in another folder):
`~/miniforge3/bin/conda init --all`
:::

## 4. Check the installation

Type this and press Enter:

```bash
conda --version
```

It should print a version number, e.g. `conda 25.x.x`.

:::{admonition} Terminal basics in 30 seconds
:class: tip

- Type a command and press **Enter** to run it.
- `conda activate NAME` switches into an environment; the prompt then starts
  with `(NAME)` instead of `(base)`.
- A program that runs in the browser (APSCALE-GUI, TTT) keeps the terminal busy.
  **Don't close the terminal** while you work. Press `Ctrl` + `C` in the
  terminal to stop the program.
- Paths with spaces must be put in quotes: `"C:\My data\project"`.
:::

## Next step

{doc}`02_environment_installation`
