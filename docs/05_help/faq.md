# FAQ & troubleshooting

## Installation

**`conda` command not found**
: Install Miniforge (see {doc}`../00_getting-started/01_conda_installation`) and
  use the conda terminal (on Windows: *Miniforge Prompt*).

**The installer says "Miniforge was not found"**
: Install Miniforge first. If it is installed in an unusual folder, start the
  installer from a terminal in which `conda` works.

**The installation stopped with an error**
: Check your internet connection and run the installer again. It continues
  where it stopped.

**A command is not found (e.g. `apscale_gui`, `taxontabletools2`)**
: Activate the environment: `conda activate metabarcoding101`.

**`vsearch`, `swarm` or `blastn` not found**
: Run the installer again. On macOS and Linux, you can also use
  `conda install -c conda-forge -c bioconda vsearch swarm blast`.

**I still have the old `apscale4` and `TTT` environments**
: They are no longer needed, see {ref}`removing the old environments <old-environments>`.

**`ModuleNotFoundError` or `ImportError: cannot import name …`**
: The installed packages don't fit together. Update **all** packages at once by
  running the installer again (see {ref}`updating <updating>`). Quick fix for a
  single missing module: `pip install <module name>`.

**`apscale_gui` stops with `TypeError: UpdateChecker.check() …`**
: APSCALE-GUI is outdated. Run the installer again.

**`RequestsDependencyWarning: urllib3 … doesn't match a supported version`**
: Only a warning, you can ignore it. To remove it:
  `pip install --upgrade requests urllib3 charset-normalizer "chardet<6"`

**`Intel MKL FATAL ERROR` or other errors with base libraries**
: Don't install the tools into the `base` environment. Use the
  `metabarcoding101` environment.

**The GUI opens in the wrong browser**
: The GUIs always open in your default browser. Copy the address from the
  terminal (e.g. `http://localhost:8501`) into the browser you want.

## APSCALE / APSCALE-GUI

**My old APSCALE project doesn't work**
: Projects created with APSCALE 3 or older are not compatible with APSCALE 4/5.
  Create a new project.

**Files or folders don't show up in the GUI**
: Click **🔄 Refresh files and folders**.

**"Some input files do not have a matching file pair"**
: Both files of a pair must have the same name and differ only in the read
  number (`_R1`/`_R2` or `_1`/`_2`). Check for typos and leftover files.

**Settings or result tables can't be written**
: Close the Excel files (e.g. the settings file) before you start a run.

**Very few reads pass primer trimming**
: Check the primer sequences (5'→3', forward = P5, reverse = P7). If your
  reads have no tags or spacers in front of the primers, `anchoring` can stay
  `False`; it only makes trimming stricter.

**Very few reads pass quality filtering**
: Check `min length` / `max length`: they refer to the fragment **without**
  primers.

**"Sample names … are reserved" or "differ only in case"**
: Rename the files (see {doc}`../00_getting-started/05_sample_names`).

## Taxonomic assignment

**APSCALE-blast: "Your database PATH contains white spaces"**
: Move the database to a folder without spaces in its path.

**APSCALE-blast is very slow**
: Use the `megablast` task (default) and close other programs. Large COI
  databases simply take longer – run it overnight.

**BOLDigger3 asks for a user name and password**
: Downloading the BOLD database requires a free account at
  [boldsystems.org](https://www.boldsystems.org). The identification itself doesn't.

**BOLDigger3 stopped in the middle of a run**
: Start the same command again. BOLDigger3 continues where it left off.

**The BOLD database I downloaded on the command line doesn't show up in the GUI**
: The GUI lists BOLD databases ending in `.duckdb` in `APSCALE_databases`,
  while `boldigger3 download_db` writes a `.ddb` file. Download the database
  from the GUI instead.

## TaxonTableTools2

**My table doesn't appear**
: Click **🔄 Refresh**, then select the table and click **📥 Load Table**.

**"The hashes between the tables do not match"**
: The read table and the taxonomy table don't belong together. Combine the ESV
  read table with the taxonomy of the ESV FASTA (`0_…`), or the OTU read table
  with the taxonomy of the OTU FASTA (`1_…`).

**"Could not find the column … in the Taxonomy Table"**
: Check the import format: **APSCALE** for APSCALE-blast, **BOLDigger** for
  BOLDigger3.

**A processing step didn't change anything**
: Each step creates a new table. Click **📥 Continue with "…"** (or load the new
  table in the sidebar) before the next step.

**A module says a program is missing (MAFFT, IQ-TREE, R, PICRUSt2)**
: Install it into the `metabarcoding101` environment, see
  {doc}`../00_getting-started/03_optional_programs`.

## Still stuck?

Open an issue in the repository of the tool (links on the
{doc}`home page <../index>`) or write an email to macher@uni-trier.de. Please
include the error message from the terminal and the versions of the tools
(shown on the Home page of the GUIs).
