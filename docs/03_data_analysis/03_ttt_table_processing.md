# TTT: cleaning and preparing the table

Raw Taxon tables contain noise: contamination, PCR artefacts, non-target taxa
and samples with too few reads. This page shows how to clean them in
**🛠️ Table Processing**, and how to convert and enrich tables in
**🔁 Table Conversion** and **🏷️ Traits**.

Every step writes a **new Taxon table** with a suffix (e.g. `_merged`,
`_NCsub`) to `TaXon_tables`. Click **📥 Continue with "…"** to work with it.

## Recommended order

```text
 Taxon table
   │
   ├─ 1. Replicate merging          (if you have replicates)
   ├─ 2. Negative control subtraction (if you have controls)
   ├─ 3. Taxonomic filter            (remove non-target taxa)
   ├─ 4. Read filter                 (optional: remove very rare detections)
   ├─ 5. Low coverage samples        (optional: remove failed samples)
   └─ 6. Normalisation               (only for read-based comparisons)
   ▼
 clean Taxon table → analyses
```

:::{tip}
Write down which steps and settings you used (or keep the file names – they
contain the suffixes). You need this for the methods section of your paper.
:::

## 🛠️ Table Processing

### 1 · Replicate Merging

Merges PCR or extraction replicates: `Sample1_A` + `Sample1_B` → `Sample1`. The
replicate ID is the text after the **last** `_`.

| Option | Meaning |
|--------|---------|
| Replicate Suffixes | **Auto-detect** (all endings after the last `_`), or **Custom** (e.g. `A,B`) |
| must be present in at least | ESVs/OTUs found in fewer replicates are removed. `2 of 2` = strict and recommended; `1` keeps everything |
| Handle samples which miss replicates | **Keep** or **Remove** samples where a replicate is missing (e.g. a failed PCR) |

The overview shows the detected suffixes and how many replicates are missing.
Reads of the kept ESVs are summed up. Output suffix: `_merged`.

### 2 · Negative Controls

Removes contamination found in your negative controls. Enter the identifier
(default `NC_`), check the selected controls, and choose how to handle them:

| Option | What happens | When to use |
|--------|--------------|-------------|
| Subtract Sum | reads of all controls are added up and subtracted from every sample | strict |
| Subtract Max | the highest read number of any control is subtracted | **a good default** (same as APSCALE) |
| Subtract Mean | the mean of the controls is subtracted | lenient |
| Remove ESVs/OTUs | every ESV/OTU found in any control is removed completely | very strict; can remove real taxa |

The controls are removed from the table afterwards. Output suffix: `_NCsub`.

:::{note}
Merge replicates **before** subtracting controls, and treat the controls the
same way as your samples (e.g. also merge control replicates).
:::

### 3 · Taxonomic Filter

Keeps or removes taxa at any taxonomic level – e.g. keep only `Arthropoda`
(phylum), remove `Homo sapiens` (species), or keep only fish (`Actinopteri`).

You can also set a **minimum similarity** (e.g. 97 %) and a **maximum
e-value**: ESVs/OTUs below these quality thresholds are removed. Give the new
table a meaningful suffix (e.g. `arthropods`).

### 4 · Read Filter

Removes very rare detections, which are often noise:

| Option | Meaning |
|--------|---------|
| Absolute Reads, per sample | in each sample, read counts below *n* are set to 0 (default 10) |
| Relative Reads, per sample | read counts below *x* % of the sample's reads are set to 0 |
| Relative Reads, per ESV/OTU | ESVs/OTUs with less than *x* % of all reads in the dataset are removed |

Output suffix: `_read-filter`.

### 5 · Low Coverage Samples

Removes samples with fewer than a minimum number of reads (sequencing depth),
e.g. failed PCRs. Use **🖥️ Basic Stats** or the rarefaction curves to choose a
sensible value.

### 6 · Normalisation

Randomly sub-samples every sample to the same number of reads (**rarefying**),
so that read-based measures are comparable. Choose a custom threshold or
**Auto-detect Minimum Threshold**. Samples with fewer reads are kept unchanged.

:::{admonition} Do I need to normalise?
:class: note
- **Presence/absence analyses** (richness, Jaccard, Venn diagrams): usually
  not.
- **Read-based analyses** (relative reads, Bray-Curtis): normalisation makes
  samples with different sequencing depths comparable.
- Normalisation removes data at random. Do it last, and only on a copy you use
  for read-based analyses.
:::

### Sample Filter and Trait Filter

**Sample Filter** keeps or removes samples by a text in their name (e.g. remove
all samples containing `2024`). **Trait Filter** keeps or removes ESVs/OTUs by
a trait column (e.g. only `freshwater` taxa, see Traits below).

## 🔁 Table Conversion

| Tab | What it does |
|-----|--------------|
| Simplify | merges all ESVs/OTUs with **identical taxonomy** into one row (the most abundant sequence is kept). Use it for species lists; don't use it for haplotype analyses |
| Combine Tables | adds a second Taxon table (e.g. another sequencing run). Shared ESVs are merged; sample names must be different |
| Sort Samples | changes the order of the samples (and thus in all plots) |
| Rename Samples | renames samples |
| Export FASTA | writes the sequences of the table to a FASTA file |
| ORF Check | checks protein-coding markers (e.g. COI) for open reading frames: sequences with stop codons in all frames are likely pseudogenes or artefacts |

## 🏷️ Traits

Traits are extra columns in the Taxon table that describe each taxon. They can
be used in filters, plots and the GBIF modules.

Traits From File
: Add your own traits (e.g. feeding type, Red List status) from an Excel table.
  The first column must be a taxonomic level (e.g. `Species`), the other
  columns are the traits.

GBIF Traits
: Adds the accepted name, habitat (freshwater, marine, terrestrial) and the
  IUCN Red List category from GBIF.

PICRUSt2 (Bacteria)
: Predicts the functions of bacterial communities from 16S data. The results
  (KEGG orthologs, enzymes, MetaCyc pathways) are saved as Taxon tables that
  you can analyse in TTT like any other. Needs PICRUSt2
  ({doc}`installation <../00_getting-started/03_optional_programs>`).

## Next step

{doc}`04_ttt_analyses`
