# APSCALE-Nanopore

[APSCALE-Nanopore](https://github.com/TillMacher/apscale_nanopore) is the
metabarcoding pipeline for **Oxford Nanopore** data. It takes you from the raw
Nanopore reads to the read table and the taxonomic assignment – in one tool,
with a graphical interface or on the command line. It can even process the
data **live while the sequencer is running**.

**Input:** Nanopore reads (`.fastq` or `.fastq.gz`), demultiplexed or not ·
**Output:** read table (`.xlsx`/`.parquet`), sequences (`.fasta`), taxonomy
table (`.xlsx`) and quality/summary reports (`.html`) – ready for
{doc}`TaxonTableTools2 <../03_data_analysis/01_taxontabletools2>`

APSCALE-Nanopore is part of the `metabarcoding101` environment
({doc}`installation <../00_getting-started/02_environment_installation>`).

## How it differs from the Illumina workflow

| | Illumina (APSCALE) | Nanopore (APSCALE-Nanopore) |
|---|---|---|
| Reads | paired-end, merged | single long reads, both orientations |
| Demultiplexing | Demultiplexer3 (separate step) | built in (index sequences, cutadapt) |
| Quality filter | expected errors (maxEE) | mean PHRED quality score |
| Taxonomic assignment | separate step | built in (APSCALE-blast) |
| Length range | one per project | **one per sample** – several markers in one run |

## The workflow

1. **Index demultiplexing** (cutadapt) – sorts reads into samples by their
   index combination, in both orientations.
2. **Primer trimming** (cutadapt) – removes the primers; reads without primers
   are discarded.
3. **Quality filtering** (python, vsearch) – removes reads below the minimum
   mean quality and outside the sample's length range, then dereplicates.
4. **Clustering/denoising** (vsearch, swarm) – per sample, followed by chimera
   removal.
5. **Read table** – builds the read table and removes low-abundance
   OTUs/ESVs per sample.
6. **Taxonomic assignment** – APSCALE-blast against a local database.
7. **Reports** – summary report after each run, quality reports on request.

## 1. Start and create a project

::::{tab-set}
:::{tab-item} GUI
```bash
conda activate metabarcoding101
apscale_nanopore gui
```

In the sidebar, click **📂 Select projects folder** and select your
`APSCALE_projects` folder. Then create or select a project.
:::
:::{tab-item} Command line
```bash
conda activate metabarcoding101
apscale_nanopore create -p PATH/TO/My_project
```

You are asked whether your data is already demultiplexed, and the matching
settings file is created. Existing projects are never overwritten.
:::
::::

```text
APSCALE_projects/
├── APSCALE_databases/
└── My_project_apscale_nanopore/
    ├── 1_raw_data/data                ← your reads
    ├── 2_index_demultiplexing/data
    ├── 3_primer_trimming/data
    ├── 4_quality_filtering/data
    ├── 5_clustering_denoising/data
    ├── 6_read_table                   ← read table (.xlsx/.parquet)
    │   └── data                       ← OTU/ESV sequences (.fasta)
    ├── 7_taxonomic_assignment         ← taxonomy table
    ├── 8_nanopore_report              ← quality and summary reports
    └── My_project_settings.xlsx
```

## 2. Add your data and fill in the settings

Copy your `.fastq(.gz)` files to `1_raw_data/data`. The settings file has two
sheets.

**Demultiplexing sheet** – one row per sample:

| Forward index 5-3 | Forward primer 5-3 | Reverse index 5-3 | Reverse primer 5-3 | ID | Minimum length | Maximum length |
|---|---|---|---|---|---|---|
| `AGAACGACTTCCATACTCGTGTGA` | `AAACTCGTGCCAGCCACC` | `AGAACGACTTCCATACTCGTGTGA` | `GGGTATCTAATCCCAGTTTG` | Sample_1 | 157 | 177 |
| `AACGAGTCTCTTGGGACCCATAGA` | `AAACTCGTGCCAGCCACC` | `AACGAGTCTCTTGGGACCCATAGA` | `GGGTATCTAATCCCAGTTTG` | Sample_2 | 157 | 177 |

- The **index** columns are only needed for non-demultiplexed data.
- **Already demultiplexed** (one file per sample)? Import the files into the
  sheet with one click (GUI), or with
  `apscale_nanopore import_raw_data -p PATH/TO/My_project_apscale_nanopore`.
  This writes one row per file (file name = sample ID) and copies the primers
  and lengths of the first row to all samples. Check the sheet afterwards.

**Settings sheet** – defaults:

| Setting | Default | Meaning |
|---------|---------|---------|
| cpu count | auto | all cores minus two |
| allowed errors index | 3 | errors allowed when finding the index |
| allowed errors primer | 3 | errors allowed when finding the primer |
| minimum quality | 20 | reads below this mean PHRED score are discarded |
| mode | denoised OTUs | `ESVs`, `Swarms`, `denoised OTUs` or `Swarm OTUs` (see below) |
| percid | 0.97 | similarity for OTU clustering |
| alpha | 1 | denoising alpha |
| d | 1 | swarm's d value |
| representative | centroid | representative sequence of OTUs: `centroid` or `consensus` |
| minimum reads | 0.0001 | per-sample read filter: < 1 = relative (0.0001 = 0.01 %), ≥ 1 = absolute reads |
| apscale blast | Yes | run the taxonomic assignment |
| task | megablast | BLAST task |
| apscale db | | path to the database (selected automatically in the GUI) |

Modes:

ESVs
: denoising to exact sequence variants.

Swarms
: swarm clustering (the seed sequence is the representative).

denoised OTUs (default)
: denoising, then similarity clustering (`percid`). Nanopore reads contain
  more errors than Illumina reads, so OTUs are usually the better choice.

Swarm OTUs
: swarm clustering, then similarity clustering.

:::{important}
The database path must not contain spaces.
:::

## 3. Run

::::{tab-set}
:::{tab-item} GUI
Page **APSCALE-Nanopore**: download a database, adjust the settings, select
the steps and start the run. The settings are saved to the settings file when
the analysis starts.

The **Quality Report** page creates quality plots (mean PHRED score, read
length, quality vs. length); the **Summary Report** page shows reads and
OTUs/ESVs per sample after each run.
:::
:::{tab-item} Command line
| Your data | Command |
|-----------|---------|
| not demultiplexed | `apscale_nanopore run -p PROJECT` |
| demultiplexed | `apscale_nanopore run -p PROJECT -sd` (skip demultiplexing) |
| live, not demultiplexed | `apscale_nanopore run -p PROJECT -live` |
| live, demultiplexed | `apscale_nanopore run -p PROJECT -live -sd` |

`PROJECT` = `PATH/TO/My_project_apscale_nanopore`. In **live mode**, let the
sequencer write its files to `1_raw_data/data`; APSCALE-Nanopore processes new
files as they appear. Press `Ctrl` + `C` to stop.

Quality plots: `apscale_nanopore qc -p PROJECT`
:::
::::

:::{dropdown} 🔧 Advanced: single steps and on-the-fly settings
Run one step with `-step X`, or all steps from step X onwards with `-steps X`:
1 = index demultiplexing, 2 = primer trimming, 3 = quality filtering,
4 = clustering/denoising, 5 = read table, 6 = taxonomic assignment.

```bash
# only re-run the clustering
apscale_nanopore run -p PROJECT -step 4

# re-run everything from the quality filtering onwards
apscale_nanopore run -p PROJECT -steps 3
```

Settings can be changed for a single run without editing the settings file:

| Option | Setting |
|--------|---------|
| `-e1` / `-e2` | allowed errors index / primer |
| `-minlen` / `-maxlen` | minimum / maximum length (all samples) |
| `-minq` | minimum quality |
| `-mode` | clustering/denoising mode |
| `-percid` | OTU clustering similarity |
| `-alpha` | denoising alpha |
| `-d` | swarm's d value |
| `-rep` | representative sequence (`centroid` or `consensus`) |
| `-minreads` | read filter threshold |

```bash
apscale_nanopore run -p PROJECT -steps 4 -mode "Swarm OTUs" -percid 0.98
```

Re-running the index demultiplexing replaces the previous results (reads are
not added twice).
:::

## 4. Continue with TaxonTableTools2

Copy these two files into the `Import` folder of a TTT project:

- read table: `6_read_table/NAME_read_table.xlsx` (or `.parquet.snappy`)
- taxonomy table: `7_taxonomic_assignment/NAME/NAME_taxonomy.xlsx`

Then continue with {doc}`../03_data_analysis/01_taxontabletools2` (import
format **APSCALE** for both).

:::{important}
In the current versions, the Nanopore read table names its first two columns
`ID` and `Seq`, while TTT expects `hash` and `sequence`. Open the read table in
Excel, rename these two column headers, save, and then create the Taxon table.
:::

```{todo}
Align the column names of the APSCALE-Nanopore read table with APSCALE
(`hash`, `sequence`) or add a Nanopore import format to TTT, then remove the
note above. Add a small Nanopore example dataset.
```
