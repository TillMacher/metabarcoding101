# Install all tools (`metabarcoding101`)

One installer sets up everything you need for this tutorial with a
double-click, in a single conda environment called `metabarcoding101`:

- [APSCALE](https://github.com/DominikBuchner/apscale) and [APSCALE-GUI](https://github.com/TillMacher/apscale_gui)
- [APSCALE-blast](https://github.com/TillMacher/apscale_blast)
- [APSCALE-Nanopore](https://github.com/TillMacher/apscale_nanopore)
- [BOLDigger3](https://github.com/DominikBuchner/boldigger3)
- [Demultiplexer2](https://github.com/DominikBuchner/demultiplexer2) and [Demultiplexer3](https://github.com/DominikBuchner/demultiplexer3)
- [TaxonTableTools2](https://github.com/TillMacher/TaxonTableTools2) (TTT)
- the command-line programs **vsearch**, **swarm**, **cutadapt** and **blast+**

## 1. Download the installer

Download **[env_installers.zip](https://github.com/TillMacher/metabarcoding101/raw/main/env_installers.zip)**
and unzip it. It contains:

| System  | Installer |
|---------|-----------|
| Windows | `W11/Install_metabarcoding101.bat` |
| macOS   | `Mac/Install_metabarcoding101.command` |
| Linux   | `Mac/Install_metabarcoding101.command` |

:::{important}
On macOS, download the **zip file**. A single `.command` file downloaded
through the browser loses its permission to run.
:::

## 2. Run the installer

Windows
: Double-click `Install_metabarcoding101.bat`. If Windows shows *"Windows
  protected your PC"*, click **More info → Run anyway**.

macOS
: Double-click `Install_metabarcoding101.command`. If macOS blocks the file, open
  **System Settings → Privacy & Security**, scroll down and click **Open Anyway**
  (older macOS versions: **right-click → Open → Open**). Alternative: open
  Terminal, type `bash ` followed by a space, drag the file into the window and
  press Enter.

Linux
: Run `bash Install_metabarcoding101.command` in a terminal.

The installer will

1. find your Miniforge installation,
2. ask you to confirm (type `y`),
3. download the latest environment file and create the `metabarcoding101` environment,
4. install vsearch, swarm, blast+ and the browser that the GUIs use to download databases,
5. check that everything works.

This takes about **5–15 minutes** and needs about **5 GB** of disk space.

## 3. Start the tools

Open a new conda terminal (see {doc}`01_conda_installation`) and activate the
environment:

```bash
conda activate metabarcoding101
```

Then start the tool you need:

| Command | Tool |
|---------|------|
| `apscale_gui` | APSCALE-GUI (Illumina data) |
| `apscale_nanopore gui` | APSCALE-Nanopore (Nanopore data) |
| `taxontabletools2` | TaxonTableTools2 (data analysis) |

:::{tip}
Prefer a double-click? Run these commands once to create shortcuts on your
desktop:

```bash
apscale_gui --shortcut
apscale_nanopore --shortcut
taxontabletools2 --shortcut
```
:::

## 4. Check the installation (optional)

```bash
conda activate metabarcoding101
vsearch --version
swarm --version
blastn -version
cutadapt --version
```

Each command should print a version number without errors. The **Home** page of
APSCALE-GUI also shows which tools and package versions are installed.

(updating)=
## Updating

Simply **run the installer again**. It detects the existing environment and
updates all tools to the latest version.

:::{warning}
Always update **all** packages together. Mixing old and new versions leads to
errors such as `ImportError: cannot import name ...`.
:::

(old-environments)=
## Removing the old environments

The tools used to be installed in separate environments (`apscale4` and `TTT`).
They are no longer needed. Once the new environment works, you can delete them:

```bash
conda remove -n apscale4 --all
conda remove -n TTT --all
```

Desktop shortcuts that you created earlier still start the old environments.
Create them again with the commands above.

:::{warning}
Projects created with APSCALE 3 or older don't work with APSCALE 4/5. If you
still have the very old `apscale` environment (Python 3.10), remove it with
`conda remove -n apscale --all`.
:::

(manual-installation)=
## Manual installation

:::{dropdown} 🔧 Advanced: manual installation (if the installer fails)

1. Download [metabarcoding101_env.yml](https://github.com/TillMacher/metabarcoding101/raw/main/environments/metabarcoding101_env.yml).
2. In the conda terminal, go to the download folder and create the environment:

   ```bash
   cd Downloads
   conda env create -f metabarcoding101_env.yml
   conda activate metabarcoding101
   ```

3. Install vsearch, swarm and blast+:

   - macOS / Linux: `conda install -c conda-forge -c bioconda vsearch swarm blast`
   - Windows: download [vsearch](https://github.com/torognes/vsearch/releases),
     [swarm](https://github.com/torognes/swarm/releases) and
     [blast+](https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/LATEST/), and
     copy the files of each `bin` folder into the `bin` folder of the environment
     (e.g. `C:\Users\<you>\miniforge3\envs\metabarcoding101\bin`; create it if it
     does not exist).

4. Install the browser that the GUIs use to download all databases at once:

   ```bash
   playwright install chromium
   ```
:::

:::{seealso}
A [video tutorial](https://www.youtube.com/watch?v=c6pm0FhcINI) shows the
installation on Windows and macOS (recorded with the older manual installation).
Problems? See {doc}`../05_help/faq`.
:::

## Next step

{doc}`04_example_data` (or {doc}`03_optional_programs`, only needed for a few TTT modules)
