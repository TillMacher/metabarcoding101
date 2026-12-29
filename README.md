# Metabarcoding 101

Installer and tutorial for DNA metabarcoding with **APSCALE** and **TaxonTableTools**.

📖 **Read the tutorial here:** https://metabarcoding101.readthedocs.io

## Installation

1. **Install Miniforge** (once): [Windows](https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Windows-x86_64.exe) · [macOS (Apple silicon)](https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-MacOSX-arm64.pkg) · [macOS (Intel)](https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-MacOSX-x86_64.pkg)
2. **Download [env_installers.zip](https://github.com/TillMacher/metabarcoding101/raw/main/env_installers.zip)** and unzip it.
3. **Double-click the installer:** `W11/Install_metabarcoding101.bat` (Windows) or `Mac/Install_metabarcoding101.command` (macOS).

It installs [APSCALE](https://github.com/DominikBuchner/apscale), [APSCALE-GUI](https://github.com/TillMacher/apscale_gui), [APSCALE-blast](https://github.com/TillMacher/apscale_blast), [APSCALE-Nanopore](https://github.com/TillMacher/apscale_nanopore), [BOLDigger3](https://github.com/DominikBuchner/BOLDigger3), [Demultiplexer2](https://github.com/DominikBuchner/demultiplexer2), [Demultiplexer3](https://github.com/DominikBuchner/demultiplexer3), [TaxonTableTools2](https://github.com/TillMacher/TaxonTableTools2), vsearch, swarm and blast+ into one conda environment:

```
conda activate metabarcoding101
apscale_gui             # Illumina data
apscale_nanopore gui    # Nanopore data
taxontabletools2        # data analysis
```

To update all tools, run the installer again. For details and troubleshooting, see the [installation guide](https://metabarcoding101.readthedocs.io/en/latest/00_getting-started/index.html).

## For developers

* `environments/metabarcoding101_env.yml`: the packages of the environment. The installers always download the latest version from this repository.
* `env_installers/`: the installers. After changing them, create the zip file again (keeps the macOS file executable): `zip -r env_installers.zip env_installers`
* `docs/`: the tutorial website.
