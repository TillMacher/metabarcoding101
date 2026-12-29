# APSCALE-blast

[APSCALE-blast](https://github.com/TillMacher/apscale_blast) assigns taxonomy
to ESVs/OTUs with a local **BLASTn** search against a reference database, and
then filters the hits to one taxonomy per sequence.

**Input:** `.fasta` file with ESV/OTU sequences + a reference database ·
**Output:** taxonomy table (`.xlsx`) with the best hit per sequence, flags for
ambiguous assignments and the thresholds used

APSCALE-blast has five functions:

| Command | What it does |
|---------|--------------|
| `apscale_blast` | taxonomic assignment (the main function) |
| `apscale_blast gbif` | validates species with GBIF occurrences; replaces synonyms |
| `apscale_blast dboptimiser` | calculates database-specific similarity thresholds |
| `apscale_blast dbcreator` | creates your own database (graphical interface) |
| `apscale_blast -h` | shows all options (also: `apscale_blast gbif -h`, …) |

## 1. Download a reference database

Pre-compiled databases are available on the
[APSCALE database server](https://seafile.rlp.net/d/c172d076de1e4c45b594/) and
are updated regularly. Download the database that fits your marker, unzip it
and store it in `APSCALE_projects/APSCALE_databases`. In the GUI, use the
**🌐 Database Hub** or **📥 Download All Latest Databases** buttons.

| Database | Marker / group |
|----------|----------------|
| MIDORI2 | mitochondrial markers of eukaryotes: COI (`CO1`), 12S (`srRNA`), 16S (`lrRNA`), … |
| SILVA | 16S / 18S rRNA |
| PR2 | 18S rRNA, protists |
| UNITE | ITS, fungi and eukaryotes |
| Diat.barcode | rbcL, diatoms |
| ITS2 vascular plants | ITS2, plants |
| CRUX / Anacapa | trnL, plants |

:::{important}
- The **database path must not contain spaces** (BLAST can't handle them).
- Each database folder contains a `citation.txt`. **Cite the database** you used
  (see {doc}`../05_help/citation`).
:::

## 2. Run APSCALE-blast

::::{tab-set}
:::{tab-item} GUI
Page **🎯 APSCALE-BLAST** → select **Database** and **Query FASTA** → **🎯 Start
taxonomic assignment**. See {doc}`../04_apscale_gui/02_taxonomic_assignment`.
:::
:::{tab-item} Command line
```bash
apscale_blast -db PATH/TO/DATABASE -q PATH/TO/ESVs.fasta -o PATH/TO/OUTPUT_FOLDER
```

Use **full paths**, e.g.
`/Users/you/APSCALE_projects/APSCALE_databases/MIDORI2_UNIQ_NUC_GB266_CO1_BLAST`.
:::
::::

What happens:

1. The FASTA file is split into subsets (default: 100 sequences each).
2. The subsets are BLASTed in parallel against the database.
3. The hits of each sequence are filtered (see below).
4. All sequences are written to one taxonomy table; sequences without any hit
   are added as **No Match**.

## 3. How the best hit is chosen

For each sequence, APSCALE-blast looks at all its hits (default: up to 20):

1. **Best hits:** keeps the hits with the lowest e-value and highest similarity
   (filter mode, see options).
2. **Reference rating:** if the database contains quality ratings of the
   reference sequences, hits with a much lower rating than the best one are
   dropped (`Rating drop` column).
3. **Similarity thresholds:** the taxonomy is trimmed to the level supported by
   the similarity (default: species 98 %, genus 95 %, family 90 %, order 87 %,
   class 85 %).
4. **Several taxa left?** The conflict is resolved and flagged:

| Flag | Meaning | Example result |
|------|---------|----------------|
| F1 (Dominant species) | one species is supported by more hits than any other | that species |
| F2 (Two species of one genus) | two species of the same genus fit equally well | `Leuciscus idus/leuciscus` |
| F3 (Multiple species of one genus) | three or more species of one genus | `Baetis sp.` |
| F4 (Trimming to MRCA) | taxa of different genera or higher | the most recent common taxon, e.g. family |

The `Ambiguous taxa` column lists all candidate species (with their rating `r`
and number of hits `n`), so you can always see what the alternatives were.

## 4. Output

With `-o my_run`, the results are written to:

```text
my_run/
├── my_run_taxonomy.xlsx              ← the taxonomy table (→ TaxonTableTools2)
├── <database>_blastn_run_settings.xlsx  ← all settings of this run
├── IDs.txt
└── subsets/                          ← raw and filtered BLAST hits per subset
```

In the GUI, the folder is `11_read_table/data/blastn_<fasta name>/`.

Columns of the taxonomy table:

| Column | Meaning |
|--------|---------|
| `unique ID` | the hash of the ESV/OTU (links to the read table) |
| `Kingdom` … `Species` | taxonomy, trimmed according to the similarity |
| `Similarity`, `E-value` | of the best hit |
| `Rating` | quality rating of the reference (if available) |
| `Flag`, `Ambiguous taxa` | see above |
| `Rating drop` | species removed because of a low reference rating |
| `Thresholds` | which thresholds were used for this sequence |
| `Status` | database used |

## 5. Check species with GBIF (optional, recommended)

Is the assigned species plausible in your study region? `apscale_blast gbif`
searches GBIF occurrence records for every species assignment:

```bash
# Validate with occurrences in Germany, Luxembourg and France
apscale_blast gbif -countries DE,LU,FR -q my_run/my_run_taxonomy.xlsx

# Only replace synonyms by their accepted names (GBIF backbone)
apscale_blast gbif -synonyms -q my_run/my_run_taxonomy.xlsx
```

The search area is given as countries (`-countries`), a continent
(`-continent europe`) or a circle (`-latlonrad "50.1,6.2,100"` = latitude,
longitude, radius in km). New flags are added:

| Flag | Meaning |
|------|---------|
| F5 (GBIF: most abundant of ambiguous taxa) | of several candidate species, only one is common in the region → it is chosen |
| F6 (GBIF: no occurrence in region) | the species has no GBIF record in the region → check carefully |
| F7 (GBIF: replaced by most abundant species of genus) | only with `-f7`: replaced by the most common species of the same genus in the region |
| F8 (GBIF: synonym replaced by accepted name) | the name was updated to the accepted GBIF name |

The results are saved next to the input as `…_taxonomy_gbif.xlsx` (and `.csv`),
plus a map (`…_map.png`). Use the `_gbif.xlsx` table for TaxonTableTools2.

:::{note}
The validation works per ESV on the whole dataset, not per sample. To check
species per sampling site, use the GBIF modules of
{doc}`TaxonTableTools2 <../03_data_analysis/05_ttt_external_data>` or of the
{doc}`APSCALE analyze module <../03_data_analysis/02_apscale_data_analysis>`.
:::

:::{dropdown} 🔧 Advanced: all options of the main function
**Main settings**

| Argument | Description | Default |
|----------|-------------|---------|
| `-database`, `-db` | path to the reference database | *required* |
| `-query_fasta`, `-q` | path to the query FASTA file | *required* |
| `-out`, `-o` | output folder | `./blastn` |

**BLASTn settings**

| Argument | Description | Default |
|----------|-------------|---------|
| `-n_cores` | number of CPU cores | CPU count − 2 |
| `-task` | `blastn`, `megablast` or `dc-megablast` | `megablast` |
| `-subset_size` | sequences per FASTA subset | `100` |
| `-max_target_seqs` | maximum hits kept per sequence | `20` |
| `-masking` | pass to **disable** low-complexity masking | masking on |

**Filter settings**

| Argument | Description | Default |
|----------|-------------|---------|
| `-thresholds` | own thresholds for species, genus, family, order, class, e.g. `98,95,90,87,85` | `db_thresholds.xlsx` of the database, else `98,95,90,87,85` |
| `-threshold_level` | `all` = database-wide thresholds; `class`, `order`, … = taxon-specific thresholds from `db_thresholds.xlsx` | `all` |
| `-filter` | `1` = similarity → e-value, `2` = e-value → similarity, `3` = similarity only | `2` |
| `-rating_range` | hits with a rating lower than *best rating − range* are dropped | `5` |
| `-sim_range` | also keep hits up to *x* % below the best similarity | `0` |

**Re-BLAST settings**

| Argument | Description | Default |
|----------|-------------|---------|
| `-reblast_db`, `-db2` | second database for sequences without a good assignment | – |
| `-reblast_sim` | re-BLAST sequences below this similarity (also: no species, or F2/F3) | `99` |
| `-reblast_only` | re-BLAST an existing taxonomy table instead of running a new search | – |

**Misc:** `-blastn_exe` = path to the BLASTn program (default `blastn`).
:::

:::{dropdown} 🔧 Advanced: re-BLAST against a second database
Typical use: first BLAST against a large public database, then re-BLAST
everything without a convincing species-level hit against a regional or
in-house reference library.

```bash
# in one run
apscale_blast -db ./MIDORI2_CO1_BLAST -db2 ./my_local_db -q ./ESVs.fasta -o ./my_run

# for an existing result
apscale_blast -reblast_only ./my_run/my_run_taxonomy.xlsx -db2 ./my_local_db -q ./ESVs.fasta
```

Re-BLASTed are all sequences below `-reblast_sim` (default 99 %), without a
species name, or flagged F2/F3. The merged result is saved as
`my_run_reblast_taxonomy.xlsx` (or `…_taxonomy_reblast.xlsx` with
`-reblast_only`).
:::

:::{dropdown} 🔧 Advanced: database-specific thresholds (`dboptimiser`)
Fixed thresholds like 98 % for species are a rule of thumb. How similar species
really are differs between groups and markers. `dboptimiser` estimates
thresholds from the database itself (leave-one-out: each reference sequence is
assigned against the rest of the database):

```bash
apscale_blast dboptimiser -db ./MIDORI2_srRNA_BLAST
```

| Argument | Description | Default |
|----------|-------------|---------|
| `-taxon_level` | level for taxon-specific thresholds | `class` |
| `-fp_weight` | weight of wrong assignments vs. too coarse assignments; `2` or higher = more conservative | `1` |
| `-full_benchmark`, `-f` | also benchmark the filter settings | off |
| `-n_test` | number of test sequences for the benchmark | `1000` |

The result, `db_thresholds.xlsx`, is saved in the database folder and is then
**used automatically** for this database. With `-threshold_level class`, each
sequence gets the thresholds of its class (classes with fewer than 50 reference
sequences use the database-wide values).
:::

:::{dropdown} 🔧 Advanced: create your own database (`dbcreator`)
```bash
apscale_blast dbcreator
```

opens a graphical interface in the browser to build an APSCALE-blast database
from public sources or from your own sequences (`.fasta` or `.xlsx`; a template
is provided). See the
[APSCALE-blast repository](https://github.com/TillMacher/apscale_blast) for details.
:::

:::{tip}
For large datasets and large databases (e.g. COI), keep the default task
`megablast`. It is much faster than `blastn`, with very similar results for
close matches.
:::

## Next step

{doc}`Data analysis <../03_data_analysis/index>`, or additionally
{doc}`02_boldigger3` for COI data.
