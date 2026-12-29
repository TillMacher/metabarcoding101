#!/usr/bin/env bash
# Double-click this file in Finder to install (or update) the metabarcoding101 conda environment.
# Linux: run "bash <this file>" in a terminal.

# --------------------------------------------------------------------------
#  Settings
# --------------------------------------------------------------------------
ENV_NAME="metabarcoding101"
ENV_URL="https://raw.githubusercontent.com/TillMacher/metabarcoding101/main/environments/metabarcoding101_env.yml"
CONDA_TOOLS="vsearch=2.30.0 swarm=3.1.5 blast=2.16.0"
MODULES="apscale, apscale_gui, apscale_blast, apscale_nanopore, boldigger3, demultiplexer2, demultiplexer3, taxontabletools2"
DISK_SPACE="5 GB"

fail() {
    echo
    echo "[x] $1"
    echo
    echo "Installation did not complete."
    read -r -p "Press Enter to close this window..."
    exit 1
}

echo "============================================================"
echo "  Installing the $ENV_NAME conda environment"
echo "============================================================"
echo

# --------------------------------------------------------------------------
#  1. Find Miniforge (Miniconda / Anaconda also work)
# --------------------------------------------------------------------------
ROOT=""
for d in "$HOME/miniforge3" "$HOME/opt/miniforge3" "/opt/miniforge3" \
         "/opt/homebrew/Caskroom/miniforge/base" "/usr/local/Caskroom/miniforge/base" \
         "$HOME/miniconda3" "$HOME/anaconda3" "$HOME/opt/miniconda3" "$HOME/opt/anaconda3" \
         "/opt/miniconda3" "/opt/anaconda3" \
         "/opt/homebrew/Caskroom/miniconda/base" "/usr/local/Caskroom/miniconda/base"; do
    if [ -z "$ROOT" ] && [ -f "$d/etc/profile.d/conda.sh" ]; then
        ROOT="$d"
    fi
done
# Installed in another folder: use the conda of this terminal
if [ -z "$ROOT" ] && [ -n "$CONDA_EXE" ] && [ -x "$CONDA_EXE" ]; then
    ROOT="$(cd "$(dirname "$CONDA_EXE")/.." && pwd)"
fi
[ -n "$ROOT" ] || fail "Miniforge was not found. Please install Miniforge first:
    Apple Silicon (M1 or newer): https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-MacOSX-arm64.pkg
    Intel:                       https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-MacOSX-x86_64.pkg"

echo "[+] Found conda in: $ROOT"

# --------------------------------------------------------------------------
#  Disclaimer
# --------------------------------------------------------------------------
echo
echo "------------------------------------------------------------"
echo "  Before you continue"
echo "------------------------------------------------------------"
echo "  This will install:"
echo "    - APSCALE, APSCALE-GUI, APSCALE-blast, APSCALE-Nanopore"
echo "    - BOLDigger3, Demultiplexer2, Demultiplexer3"
echo "    - TaxonTableTools2"
echo "    - vsearch, swarm, blast+"
echo "    - Chromium (browser for the database download)"
echo
echo "  Disk space needed:  about $DISK_SPACE"
echo "  Environment name:   $ENV_NAME"
echo "  Internet:           required during the installation"
echo "  Duration:           about 5-15 minutes"
echo
echo "  The software is provided \"as is\", without warranty of any kind."
echo "------------------------------------------------------------"
echo
while true; do
    read -r -p "Do you want to continue? [y/n]: " answer
    case "$answer" in
        [Yy]|[Yy][Ee][Ss]) break ;;
        [Nn]|[Nn][Oo])
            echo
            echo "Installation cancelled. Nothing was changed."
            echo
            read -r -p "Press Enter to close this window..."
            exit 0 ;;
        *) echo "Please type y or n." ;;
    esac
done
echo
# shellcheck disable=SC1091
source "$ROOT/etc/profile.d/conda.sh"

# --------------------------------------------------------------------------
#  2. Download the latest environment file
# --------------------------------------------------------------------------
YML="${TMPDIR:-/tmp}/${ENV_NAME}_env.yml"
echo "[+] Downloading the environment file..."
curl -fsSL "$ENV_URL" -o "$YML" || fail "Download failed. Please check your internet connection."

# --------------------------------------------------------------------------
#  3. Create or update the environment
# --------------------------------------------------------------------------
# Use ready-made packages where possible (some new versions are not available ready-made for older Macs)
export PIP_PREFER_BINARY=1

if conda env list | grep -q "^${ENV_NAME} "; then
    echo "[+] The environment already exists. Updating it. This can take a few minutes..."
    echo
    # No "--prune": it would remove optional programs that were added later (e.g. MAFFT for TTT)
    conda env update -n "$ENV_NAME" -f "$YML" || fail "Updating the environment failed. See the messages above. Tip: simply run the installer again."
else
    echo "[+] Creating the environment. This can take 5-15 minutes..."
    echo
    conda env create -n "$ENV_NAME" -f "$YML" || fail "Creating the environment failed. See the messages above. Tip: simply run the installer again."
fi
conda activate "$ENV_NAME" || fail "The environment could not be activated."

# --------------------------------------------------------------------------
#  4. Install vsearch, swarm and blast+
# --------------------------------------------------------------------------
echo
echo "[+] Installing vsearch, swarm and blast+..."
# shellcheck disable=SC2086
conda install -y -n "$ENV_NAME" --override-channels -c conda-forge -c bioconda $CONDA_TOOLS \
    || fail "vsearch, swarm and blast+ could not be installed. Tip: simply run the installer again."

# --------------------------------------------------------------------------
#  5. Install the browser for the database download
# --------------------------------------------------------------------------
echo
echo "[+] Installing Chromium..."
python -m playwright install chromium \
    || echo "[!] Chromium could not be installed. It is only needed to download all databases at once in the GUIs."

# --------------------------------------------------------------------------
#  6. Check the installation
# --------------------------------------------------------------------------
echo
echo "[+] Checking the installation..."
python -c "import $MODULES" || fail "The environment was created, but a package could not be loaded (see above)."
for tool in vsearch swarm blastn cutadapt; do
    "$tool" --help >/dev/null 2>&1 || "$tool" -h >/dev/null 2>&1 || fail "$tool does not work. Tip: simply run the installer again."
    echo "    [ok] $tool"
done

rm -f "$YML"
echo
echo "============================================================"
echo "  Done! The $ENV_NAME environment is ready."
echo
echo "  To start, open a new Terminal window and type:"
echo
echo "      conda activate $ENV_NAME"
echo
echo "  and then one of these commands:"
echo
echo "      apscale_gui            (Illumina data)"
echo "      apscale_nanopore gui   (Nanopore data)"
echo "      taxontabletools2       (data analysis)"
echo "============================================================"
echo
read -r -p "Press Enter to close this window..."
