# Metabarcoding 101

A hands-on tutorial for analysing DNA metabarcoding data, from raw sequencing
reads to taxon tables, figures and statistics. No programming experience is
needed: every step can be done in a graphical interface that opens in your web
browser. Command-line users find the matching commands on every page.

## The workflow

```text
 raw reads (FASTQ)
        │
        ▼
 1. Read processing         Demultiplexer2 → APSCALE
        │                   → read tables (ESVs + OTUs) + sequences (FASTA)
        ▼
 2. Taxonomic assignment    APSCALE-blast  and/or  BOLDigger3
        │                   → taxonomy table
        ▼
 3. Data analysis           TaxonTableTools2  (+ APSCALE analyze module)
                            → Taxon table, figures, diversity, statistics
```

| You have… | Use… |
|-----------|------|
| Illumina paired-end data | **APSCALE-GUI** for steps 1 + 2, then **TaxonTableTools2** for step 3 |
| Oxford Nanopore data | **APSCALE-Nanopore** for steps 1 + 2, then **TaxonTableTools2** for step 3 |

:::{tip}
**New here?** Read {doc}`00_getting-started/00_introduction`, install the tools,
then follow {doc}`00_getting-started/06_complete_workflow`. It takes you through
the whole workflow with the example dataset in about one hour.
:::

## Tools at a glance

| Tool | What it does | Source |
|------|--------------|--------|
| **Installer** | Installs everything with a double-click (Windows & macOS) | [GitHub](https://github.com/TillMacher/metabarcoding101) |
| **Demultiplexer2** | Sorts paired-end Illumina reads into samples by their inline tags | [GitHub](https://github.com/DominikBuchner/demultiplexer2) |
| **APSCALE** | Turns raw reads into read tables (merging, trimming, filtering, denoising, clustering) | [GitHub](https://github.com/DominikBuchner/apscale) |
| **APSCALE-blast** | Assigns taxonomy with BLAST against local reference databases; GBIF validation | [GitHub](https://github.com/TillMacher/apscale_blast) |
| **BOLDigger3** | Assigns taxonomy against the BOLD Systems v5 database | [GitHub](https://github.com/DominikBuchner/boldigger3) |
| **APSCALE-GUI** | Graphical interface for Demultiplexer2, APSCALE, APSCALE-blast and BOLDigger3 | [GitHub](https://github.com/TillMacher/apscale_gui) |
| **APSCALE-Nanopore** | The same workflow for Oxford Nanopore data, incl. live processing | [GitHub](https://github.com/TillMacher/apscale_nanopore) |
| **TaxonTableTools2** | Processes, analyses and plots Taxon tables (diversity, ordination, GBIF, indices) | [GitHub](https://github.com/TillMacher/TaxonTableTools2) |

:::{note}
All tools are installed into **one conda environment** called
`metabarcoding101`. See {doc}`00_getting-started/index`.
:::

:::{admonition} Tested versions
This tutorial was written for APSCALE 5.0, APSCALE-GUI 4.0, APSCALE-blast 3.0,
APSCALE-Nanopore 2.0, BOLDigger3 3.0, Demultiplexer2 1.1 and
TaxonTableTools2 3.0 (December 2026). Newer versions may look slightly different.
:::

## How to read this tutorial

Each page is written for two audiences:

- **Beginners** follow the main text from top to bottom. Default settings are
  explained, and you can leave them as they are.
- **Advanced users** open the boxes marked **🔧 Advanced**. They explain the
  options in more detail, how to change them and when this makes sense.

Where a step can be done in the graphical interface *and* on the command line,
you can switch between both with tabs:

::::{tab-set}
:::{tab-item} GUI
Click buttons in your browser.
:::
:::{tab-item} Command line
Type commands into the conda terminal.
:::
::::

```{toctree}
:hidden:
:caption: Getting started

00_getting-started/00_introduction
00_getting-started/index
00_getting-started/04_example_data
00_getting-started/05_sample_names
00_getting-started/06_complete_workflow
```

```{toctree}
:hidden:
:caption: 1 · Read processing

01_read_processing/index
01_read_processing/01_demultiplexer2
01_read_processing/02_apscale
```

```{toctree}
:hidden:
:caption: 2 · Taxonomic assignment

02_taxonomic_assignment/index
02_taxonomic_assignment/01_apscale_blast
02_taxonomic_assignment/02_boldigger3
```

```{toctree}
:hidden:
:caption: 3 · Data analysis

03_data_analysis/index
03_data_analysis/01_taxontabletools2
03_data_analysis/03_ttt_table_processing
03_data_analysis/04_ttt_analyses
03_data_analysis/05_ttt_external_data
03_data_analysis/02_apscale_data_analysis
```

```{toctree}
:hidden:
:caption: APSCALE-GUI

04_apscale_gui/index
04_apscale_gui/01_read_processing
04_apscale_gui/02_taxonomic_assignment
```

```{toctree}
:hidden:
:caption: Nanopore data

06_nanopore/index
```

```{toctree}
:hidden:
:caption: Help

05_help/faq
05_help/glossary
05_help/citation
```
