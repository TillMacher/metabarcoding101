# Overview

**Goal:** combine read table and taxonomy, clean the data, add metadata, and
turn it into figures and statistics.

**Input:** the read table from {doc}`APSCALE <../01_read_processing/02_apscale>`
and the taxonomy table from
{doc}`APSCALE-blast <../02_taxonomic_assignment/01_apscale_blast>` or
{doc}`BOLDigger3 <../02_taxonomic_assignment/02_boldigger3>`

| Tool | Use it for | Start with |
|------|------------|------------|
| **TaxonTableTools2** | creating the Taxon table, cleaning, diversity analyses, plots, GBIF, ecological indices | `taxontabletools2` |
| **APSCALE analyze module** | adding metadata to the APSCALE read data store, GBIF name checks, ENA upload preparation, exporting filtered read tables – also for very large datasets | `apscale --analyze` |

**Environment:** `conda activate metabarcoding101`

## Which one do I need?

For most projects: **TaxonTableTools2 only.** It covers everything from the
Taxon table to the final figures.

Use the **APSCALE analyze module** in addition if you

- want to **submit your raw data to ENA** (it prepares the upload), or
- have a **very large dataset** (millions of sequences, thousands of samples)
  and want to filter or split it before loading it into TTT.

## TaxonTableTools2 chapters

| Page | Content |
|------|---------|
| {doc}`01_taxontabletools2` | start TTT, projects, create and load a Taxon table, settings |
| {doc}`03_ttt_table_processing` | replicates, negative controls, filters, normalisation, conversions, traits |
| {doc}`04_ttt_analyses` | read proportions, alpha and beta diversity, Venn/UpSet, haplotypes, time series |
| {doc}`05_ttt_external_data` | maps, GBIF validation and upload, EFI, Diathor, Perlodes |
