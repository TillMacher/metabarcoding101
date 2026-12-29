# Overview

**[APSCALE-GUI](https://github.com/TillMacher/apscale_gui)** is a graphical
interface for Demultiplexer2, APSCALE, APSCALE-blast and BOLDigger3. It runs in
your web browser and guides you from the raw sequencing data to the taxonomy
table – no commands needed. It runs exactly the same steps as the command-line
chapters, so you can switch between both at any time.

![APSCALE-GUI start window](https://raw.githubusercontent.com/TillMacher/apscale_gui/master/_figures/Apscale_gui_1.png)

## Start the GUI

```bash
conda activate metabarcoding101
apscale_gui
```

The interface opens in your default browser (use `apscale_gui dark` for dark
mode). Keep the terminal open: it shows the live progress of every run.

:::{tip}
The GUI opens in another browser than you like? Copy the address shown in the
terminal (e.g. `http://localhost:8501`) into the browser you want.
:::

## The pages

| Section | Page | What you do there |
|---------|------|-------------------|
| Start | 🏠 Home | overview of the active project (raw files, demultiplexed files, FASTA files, databases), installed tools and versions, links and citations |
| Raw Data Processing | 🔀 Demultiplexing | primer set, tagging scheme, Demultiplexer2 |
| | 🧬 APSCALE | settings and run of the read processing |
| Taxonomic Assignment | 🎯 APSCALE-BLAST | download databases, run BLAST |
| | 🔎 BOLDigger3 | download the BOLD database, run BOLDigger3 |
| Downstream | 📊 Data Analysis | open the APSCALE analyze module, or continue with TaxonTableTools2 |

## Set up your projects folder (once)

1. Create a folder for all your projects, e.g. `APSCALE_projects` on your
   desktop (no spaces in the path!).
2. In the sidebar under **📂 Working directory**, paste the path to this folder
   and click **💾 Remember project folder**.
3. Click **Create database and tagging scheme folders**.

```text
APSCALE_projects/
├── APSCALE_databases/         ← shared by all projects
├── APSCALE_tagging_schemes/   ← shared by all projects
└── My_project_apscale/        ← one folder per project
```

## Create a project

In the sidebar, open **➕ Create new project**, enter a name and click
**⚙️ Create project**. Select it as **Active project**. This creates the same
folder structure and settings file as the command-line version (see
{doc}`../01_read_processing/02_apscale`).

## Add your data

Click **📂 Open project folder** and copy your files:

Non-demultiplexed reads
: to `01_raw_data/data` → continue with **🔀 Demultiplexing**

Already demultiplexed reads (one file pair per sample)
: to `02_demultiplexing/data` → continue with **🧬 APSCALE**

Then click **🔄 Refresh files and folders** at the top of the page.

:::{important}
Both files of a pair must have the same name and differ only in the read
number, e.g. `Sample1_R1.fastq.gz` / `Sample1_R2.fastq.gz` or
`Sample1_1.fastq.gz` / `Sample1_2.fastq.gz`. Files ending in `.fq.gz` are
detected and can be renamed with one click.
:::

:::{warning}
Projects created with APSCALE 3 or older are not compatible with APSCALE 4/5.
Create a new project instead.
:::

## Next step

{doc}`01_read_processing`
