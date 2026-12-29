# What is metabarcoding?

**DNA metabarcoding** identifies many species at once from a single sample.
Instead of looking at each organism under the microscope, you extract the DNA
of the whole sample (e.g. water, soil, sediment or a bulk sample of insects),
copy a short, standardised piece of DNA – the **marker** or **barcode** – with
PCR, and sequence millions of these copies at once. Each sequence is then
compared to a **reference database** of known species.

The result is a table that tells you which taxa were found in which sample, and
how many sequencing reads each taxon received. This table is the starting point
for biodiversity analyses: species lists, diversity indices, community
comparisons or ecological assessments.

DNA that organisms leave in their environment (e.g. skin cells or mucus in a
river) is called **environmental DNA (eDNA)**. Metabarcoding of eDNA lets you
detect fish in a lake from a bottle of water, without catching a single fish.

## Typical applications

- **Biodiversity monitoring** – species lists for rivers, lakes, soils or forests
- **Ecological assessment** – e.g. fish or diatom indices for the Water Framework Directive
- **Detection of rare, protected or invasive species**
- **Before/after comparisons** – e.g. river restoration, land use change
- **Diet analysis** – what an animal ate, from faeces or gut contents
- **Bulk samples** – identifying all specimens of a Malaise trap or kick sample at once

## Marker genes

The marker decides which organisms you can detect. Common choices:

| Marker | Typical target groups | Database (examples) |
|--------|-----------------------|---------------------|
| COI | Invertebrates (e.g. insects), animals in general | BOLD, MIDORI2 |
| 12S | Fish, vertebrates | MIDORI2 |
| 16S | Bacteria (or vertebrates, mitochondrial 16S) | SILVA, MIDORI2 |
| 18S | Eukaryotes (e.g. protists) | SILVA, PR2 |
| ITS | Fungi, plants | UNITE, ITS2 plant database |
| rbcL | Diatoms | Diat.barcode |
| trnL | Plants | CRUX |

The example dataset of this tutorial uses the COI primer pair **fwhF2 / fwhR2n**
(about 205 bp), which works well for freshwater invertebrates.

## From sample to result

1. **Sampling** – collect water, soil, bulk samples, …
2. **Lab work** – DNA extraction, PCR with tagged primers, library preparation
3. **Sequencing** – usually paired-end Illumina sequencing, or Oxford Nanopore
4. **Bioinformatics** – demultiplexing, read processing, taxonomic assignment
5. **Analysis** – diversity, community composition, statistics

:::{note}
This tutorial covers steps **4 and 5**.
:::

## The four tables you will meet

Almost everything in this tutorial is about tables. It helps to know them before
you start:

Read table (from APSCALE)
: One row per sequence (ESV or OTU), one column per sample, filled with the
  number of reads. Each sequence has a unique ID, the **hash**.

Sequences (FASTA, from APSCALE)
: The DNA sequence behind each hash. This file goes into the taxonomic assignment.

Taxonomy table (from APSCALE-blast or BOLDigger3)
: One row per hash with its taxonomy (phylum … species), the similarity to the
  best reference and quality flags.

Taxon table (from TaxonTableTools2)
: Read table + taxonomy table in one file, plus a second sheet with
  **sample metadata** (site, date, coordinates, …). This is what you analyse.

```text
 Read table  ─┐
              ├─►  Taxon table  ─►  figures, diversity, statistics
 Taxonomy    ─┘
 table
```

## ESVs and OTUs

Sequencing produces many slightly different copies of the same DNA, partly due
to real genetic variation and partly due to errors. APSCALE gives you two views
of your data – and always creates **both**:

ESVs (exact sequence variants)
: Error-corrected ("denoised") unique sequences. Several ESVs can belong to the
  same species (e.g. different haplotypes). Best for population genetics and
  for comparing studies.

OTUs (operational taxonomic units)
: Groups of similar ESVs (default: 97 % similarity). Roughly one OTU per
  species. Best for species-level biodiversity analyses.

:::{tip}
Not sure which to use? Start with **ESVs** – you can always merge them later
by taxonomy in TaxonTableTools2. More terms are explained in the
{doc}`../05_help/glossary`.
:::
