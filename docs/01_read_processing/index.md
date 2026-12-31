# Overview

**Goal:** turn raw Illumina reads into read tables (ESVs and OTUs) and their
sequences.

| Step | Tool | Input | Output |
|------|------|-------|--------|
| Demultiplexing | {doc}`01_demultiplexer3` | raw `.fastq.gz` files (one pair per library) | one `.fastq.gz` pair per sample |
| Processing | {doc}`02_apscale` | demultiplexed `.fastq.gz` files | read tables (`.xlsx`, `.parquet`) + sequences (`.fasta`) |

**Environment:** `conda activate metabarcoding101`

```text
 01_raw_data ──► Demultiplexer3 ──► 02_demultiplexing
                                        │
   APSCALE:  PE merging → primer trimming → quality filtering →
             dereplication → denoising (ESVs) → [swarm] →
             [replicate merging] → [NC removal] → read table + OTUs
                                        │
                                        ▼
                                  11_read_table
```

Steps in `[brackets]` are optional.

:::{note}
Skip demultiplexing if your sequencing provider already delivered **one file
pair per sample**, and go straight to {doc}`02_apscale`.
:::

:::{seealso}
Prefer a graphical interface? The same steps in the GUI:
{doc}`../04_apscale_gui/01_read_processing`. Oxford Nanopore data:
{doc}`../06_nanopore/index`.
:::
