# Taxonomic assignment

## 🎯 APSCALE-BLAST

![APSCALE-GUI BLASTn](https://raw.githubusercontent.com/TillMacher/apscale_gui/master/_figures/Apscale_gui_4.png)

1. **Get a database.** Expand **🗄️ APSCALE databases**:
   - **🌐 Open Database Hub** – opens the database server; download single
     databases and unzip them into `APSCALE_projects/APSCALE_databases`.
   - **📥 Download All Latest Databases** – downloads and unzips all databases
     at once (large; takes a while).
   - **📂 Open APSCALE database folder** – shows what you have.
2. **1) Settings:** select the **Database** and the **Query FASTA** (ESVs:
   `0_…_sequences.fasta`, OTUs: `1_…_groups.fasta`).
3. **2) Run APSCALE-BLAST:** click **🎯 Start taxonomic assignment** and follow
   the progress in the terminal.

The result is written to
`11_read_table/data/blastn_<fasta name>/blastn_<fasta name>_taxonomy.xlsx`.

| Settings box | Defaults |
|--------------|----------|
| ⚙️ General settings | cores: all − 2 · subset size: 100 · task: `megablast` · max. target sequences: 20 |
| ⚖️ Thresholds | species 98 % · genus 95 % · family 90 % · order 87 % · class 85 % · masking on · filter mode: similarity → e-value · rating range 5 · similarity range 0 |

:::{tip}
Keep the task **megablast** for large datasets and large databases (e.g. COI).
It is much faster than `blastn`.
:::

What the settings mean, how hits are filtered and what the flags mean:
{doc}`../02_taxonomic_assignment/01_apscale_blast`.

:::{note}
The GUI always uses the thresholds shown in the **⚖️ Thresholds** box.
Database-specific thresholds (`dboptimiser`), re-BLAST against a second
database and the GBIF validation are available on the
{doc}`command line <../02_taxonomic_assignment/01_apscale_blast>`. The GBIF
validation is also available in TaxonTableTools2.
:::

## 🔎 BOLDigger3

![APSCALE-GUI BOLDigger3](https://raw.githubusercontent.com/TillMacher/apscale_gui/master/_figures/Apscale_gui_5.png)

1. **2) Local BOLD database:** enter your BOLD user name and password and click
   **📥 Download latest BOLD database** (once, and again for updates).
2. **1) Settings:** select the local BOLD database file, the **Query FASTA**,
   the **Operating mode** (e.g. *Genus and Species Search*) and the **BOLD
   database** (e.g. *ANIMAL LIBRARY (PUBLIC)* for COI).
3. **3) Run BOLDigger3:** click **🔎 Start taxonomic assignment against BOLD**.

The result is written to `11_read_table/data/boldigger3_data/`. Libraries,
modes, flags and output files: {doc}`../02_taxonomic_assignment/02_boldigger3`.

## 📊 Data Analysis

**Open APSCALE analysis window** starts the
{doc}`APSCALE analyze module <../03_data_analysis/02_apscale_data_analysis>` in
a new browser tab. For figures and statistics, continue with
{doc}`TaxonTableTools2 <../03_data_analysis/01_taxontabletools2>`.
