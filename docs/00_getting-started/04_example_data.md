# Example dataset

All chapters use the same small example dataset, so you can follow every step
yourself. It is small enough to run on a normal laptop in a few minutes.

| | |
|---|---|
| **Download** | [`_tutorial_data` folder of APSCALE-GUI](https://github.com/TillMacher/apscale_gui/tree/master/_tutorial_data) |
| **Sample type** | Freshwater invertebrates |
| **Marker / primers** | COI, fwhF2 / fwhR2n (fragment ≈ 205 bp without primers) |
| **Sequencing** | Illumina MiSeq, paired-end, 2 × 151 bp |
| **Files** | 6 libraries (file pairs `S6489Nr1_1.fastq.gz` / `S6489Nr1_2.fastq.gz` … `S6489Nr6_…`), 60,000–145,000 read pairs each |
| **Tagging** | Inline tags: each library contains **2 tag combinations** → needs demultiplexing |
| **Settings** | `Settings.xlsx` with all APSCALE settings for this dataset |

```{todo}
Confirm what the two tag combinations per library are (two PCR replicates of
one sample, as assumed in this tutorial, or two different samples), and whether
the dataset contains negative controls.
```

## Primers and tags

Primers
: fwhF2 (forward): `GGDACWGGWTGAACWGTWTAYCCHCC`
: fwhR2n (reverse): `GTRATWGCHCCDGCTARWACWGG`

Inline tags (in front of the primers)

| Tag combination | Forward tag | Reverse tag | Sample name used in this tutorial |
|-----------------|-------------|-------------|-----------------------------------|
| 1 | `AGTGAT` | `GCAT` | `S6489Nr1_A`, `S6489Nr2_A`, … |
| 2 | `CTGT` | `GTCCTA` | `S6489Nr1_B`, `S6489Nr2_B`, … |

In this tutorial, the two tag combinations of a library are treated as two
**PCR replicates** (`_A` and `_B`) of the same sample. This lets you try out
replicate merging later on.

## Download

1. Open the [`_tutorial_data` folder](https://github.com/TillMacher/apscale_gui/tree/master/_tutorial_data).
2. Download the 12 `.fastq.gz` files from `01_raw_data/data` and the
   `Settings.xlsx` file (click a file → **Download raw file**).

:::{tip}
Faster: download the whole repository as a zip
(**[apscale_gui-master.zip](https://github.com/TillMacher/apscale_gui/archive/refs/heads/master.zip)**)
and copy the `_tutorial_data` folder out of it.
:::

## Folder setup

1. Create an empty folder for all your projects, e.g. `APSCALE_projects` on
   your desktop.
2. Keep the downloaded example files somewhere you can find them, e.g.
   `Downloads/_tutorial_data`.

You will create the project itself in the next steps, from within the
APSCALE-GUI. After this tutorial, your projects folder will look like this:

```text
APSCALE_projects/
├── APSCALE_databases/          ← reference databases (shared by all projects)
├── APSCALE_tagging_schemes/    ← tagging schemes for demultiplexing
├── APSCALE_primersets/         ← primer sets for demultiplexing
├── tutorial_apscale/           ← the APSCALE project (read processing + taxonomy)
└── TTT_projects/
    └── tutorial/               ← the TaxonTableTools2 project (data analysis)
```

:::{important}
Avoid **spaces and special characters** (ä, ö, ü, é, …) in folder and file
names. Some programs, e.g. BLAST, cannot handle them. Use `_` instead:
`APSCALE_projects`, not `APSCALE projects`.
:::

## Next step

Before you start with your own data, read {doc}`05_sample_names`. With the
example data, you can go straight to {doc}`06_complete_workflow`.
