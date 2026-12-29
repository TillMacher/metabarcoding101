# The complete workflow (step by step)

This page takes you through the **whole workflow once**, from the raw example
data to your first figures. It uses the graphical interfaces only. Every step
links to a chapter with more details, and the **Command line** tabs show the
same step without the GUI.

| | |
|---|---|
| **You need** | all tools installed ({doc}`index`), the {doc}`04_example_data` |
| **Time** | about 1 hour (most of it waiting for the computer) |
| **You get** | a Taxon table, a species list, diversity plots and an ordination |

```text
 Part A · APSCALE-GUI
   1  Set up the projects folder
   2  Create a project
   3  Add the raw data
   4  Demultiplex
   5  Process the reads (APSCALE)
   6  Check the results
   7  Assign taxonomy (APSCALE-BLAST)

 Part B · TaxonTableTools2
   8  Create a TTT project and import the tables
   9  Create and load the Taxon table
  10  Clean the table (replicates, controls, filters)
  11  Analyse and plot
  12  Export, archive and cite
```

---

## Part A · From raw reads to a taxonomy table

### Step 1 · Start APSCALE-GUI and set up the projects folder

::::{tab-set}
:::{tab-item} GUI
1. Open a conda terminal and start the GUI:

   ```bash
   conda activate metabarcoding101
   apscale_gui
   ```

2. The GUI opens in your browser. In the **sidebar** under **📂 Working
   directory**, paste the path to your empty `APSCALE_projects` folder, e.g.
   `C:\Users\you\Desktop\APSCALE_projects` (Windows) or
   `/Users/you/Desktop/APSCALE_projects` (macOS).
3. Click **💾 Remember project folder**, so you don't have to enter it again.
4. Click **Create database and tagging scheme folders**. This creates
   `APSCALE_databases` and `APSCALE_tagging_schemes`.
:::
:::{tab-item} Command line
```bash
conda activate metabarcoding101
cd Desktop
mkdir APSCALE_projects
cd APSCALE_projects
```
:::
::::

:::{tip}
How to copy a folder path: **Windows** – click into the address bar of the
Explorer window and copy. **macOS** – select the folder in Finder, press
`Option` + `Cmd` + `C`.
:::

### Step 2 · Create a project

::::{tab-set}
:::{tab-item} GUI
In the sidebar, open **➕ Create new project**, type the name `tutorial` and
click **⚙️ Create project**. Select `tutorial_apscale` as **Active project**.
The **🏠 Home** page now shows an overview of the project.
:::
:::{tab-item} Command line
```bash
apscale --create_project tutorial
```
:::
::::

APSCALE creates the folder `tutorial_apscale` with one subfolder per processing
step and the settings file `Settings_tutorial.xlsx`.
→ Details: {doc}`../01_read_processing/02_apscale`

### Step 3 · Add the raw data

The example files are **not yet demultiplexed** (each file pair contains two
samples). Copy all 12 `.fastq.gz` files to:

```text
tutorial_apscale/01_raw_data/data/
```

Click **📂 Open project folder** in the sidebar to get there quickly, and
**🔄 Refresh files and folders** in the GUI afterwards.

:::{note}
Your own data is already demultiplexed (one file pair per sample)? Copy it to
`02_demultiplexing/data` instead and skip step 4.
:::

### Step 4 · Demultiplex

Open the page **🔀 Demultiplexing**. Demultiplexing needs two Excel files: the
**primer set** (which primers and tags exist) and the **tagging scheme** (which
tag combination in which file is which sample).

**4a · Primer set**

1. Open **➕ Create new primer set**, enter the name `fwhF2-fwhR2n` and
   `2` as number of primers (= number of tags per direction), and click
   **⚙️ Create primer set**.
2. Select the new primer set and click **📄 Open selected primer set**. Fill in
   the three sheets and save the file:

   | Sheet | Content |
   |-------|---------|
   | `general_information` | forward primer `GGDACWGGWTGAACWGTWTAYCCHCC`, reverse primer `GTRATWGCHCCDGCTARWACWGG` |
   | `forward_tags` | 1: `fwh_F1` · `AGTGAT` ; 2: `fwh_F2` · `CTGT` |
   | `reverse_tags` | 1: `fwh_R1` · `GCAT` ; 2: `fwh_R2` · `GTCCTA` |

**4b · Tagging scheme**

1. Switch on **➕ Create new tagging scheme** and enter the name `tutorial`.
2. Select the tag combinations used: `1- 1` and `2- 2`. Click
   **Save tagging scheme**. The Excel file opens.
3. The file has one row per file pair and one column per tag combination. Enter
   the **sample name** in each cell and save:

   | forward file name | … | fwh_F1-fwh_R1 | fwh_F2-fwh_R2 |
   |-------------------|---|---------------|---------------|
   | `S6489Nr1_1.fastq.gz` | … | `S6489Nr1_A` | `S6489Nr1_B` |
   | `S6489Nr2_1.fastq.gz` | … | `S6489Nr2_A` | `S6489Nr2_B` |
   | … | … | … | … |

**4c · Run**

Select the tagging scheme and click **🔀 Begin demultiplexing**. Follow the
progress in the terminal. The 24 demultiplexed files (12 samples × R1/R2) are
written to `02_demultiplexing/data`, and the raw files are moved to
`01_raw_data/processed`.

:::{admonition} Is my result OK?
:class: tip
The terminal reports how many reads matched a tag combination per file pair.
For the example data, expect roughly **80–90 %**. Values far below 50 % usually
mean wrong tag sequences or a wrong primer set.
:::

→ Details and command line: {doc}`../01_read_processing/01_demultiplexer2`

### Step 5 · Process the reads with APSCALE

Open the page **🧬 APSCALE**. Most settings can stay at their defaults. You
**must** fill in four fields:

| Field | Example data |
|-------|--------------|
| P5 Primer (5' – 3') | `GGDACWGGWTGAACWGTWTAYCCHCC` |
| P7 Primer (5' – 3') | `GTRATWGCHCCDGCTARWACWGG` |
| Minimum length | `195` |
| Maximum length | `215` |

The lengths are the expected fragment length **without primers** (≈ 205 bp
± 10 bp).

Then select **Run apscale (basic mode)** and click **▶️ Start raw data
analysis**. The settings are saved to `Settings_tutorial.xlsx`, and APSCALE
runs all steps one after another. Follow the progress in the terminal (a few
minutes for the example data).

:::{admonition} Why basic mode?
:class: note
Basic mode skips replicate merging and negative control removal. We do these
two steps later in TaxonTableTools2, where you can see what they change and
try different options without re-running APSCALE.
:::

::::{tab-set}
:::{tab-item} GUI
As described above.
:::
:::{tab-item} Command line
Enter the primers and lengths in `Settings_tutorial.xlsx`, set
`perform replicate merging` and `perform nc removal` to `False`, then:

```bash
apscale --run_apscale tutorial_apscale
```
:::
::::

→ Details on every step and setting: {doc}`../01_read_processing/02_apscale`

### Step 6 · Check the results

Open `tutorial_apscale/11_read_table/data`. You find:

| File | Content |
|------|---------|
| `0_tutorial_sequences.fasta` | **ESV** sequences (→ taxonomic assignment) |
| `0_tutorial_sequence_read_table_part_1.xlsx` | **ESV** read table (→ TTT) |
| `1_tutorial_groups.fasta` | **OTU** sequences (97 % sequence groups) |
| `1_tutorial_group_read_table_part_1.xlsx` | **OTU** read table |
| `*.parquet.snappy` | the same read tables in a fast format for big data |
| `tutorial_read_data_storage.duckdb` | database used by the APSCALE analyze module |

Now open `Project_report_tutorial.xlsx` in the project folder. It has one sheet
per step and shows how many reads went into and came out of each step, per
sample. Look out for:

- **PE merging:** usually > 80 % of the reads should merge.
- **Primer trimming:** a low value means wrong primer sequences.
- **Quality filtering:** a low value can mean a wrong minimum/maximum length.
- Samples with **far fewer reads** than the others.

→ What to do if a value looks wrong: {doc}`../01_read_processing/02_apscale`

### Step 7 · Assign taxonomy with APSCALE-BLAST

Open the page **🎯 APSCALE-BLAST**.

1. **Download a database.** Expand **🗄️ APSCALE databases**, click
   **🌐 Open Database Hub** and download the **MIDORI2 COI** database (its name
   contains `CO1`). Unzip it into `APSCALE_projects/APSCALE_databases` and click
   **🔄 Refresh files and folders**.
   (Or click **📥 Download All Latest Databases** – this takes a while and needs
   several GB.)
2. Select the **Database** and the **Query FASTA** `0_tutorial_sequences.fasta`.
3. Keep the settings (task `megablast`, species threshold 98 %, …) and click
   **🎯 Start taxonomic assignment**.

The result is written to
`11_read_table/data/blastn_0_tutorial_sequences/blastn_0_tutorial_sequences_taxonomy.xlsx`.
Open it: each row is one ESV (column `unique ID` = hash) with its taxonomy,
`Similarity`, `E-value` and a `Flag` column for ambiguous hits.

::::{tab-set}
:::{tab-item} GUI
As described above.
:::
:::{tab-item} Command line
```bash
cd tutorial_apscale/11_read_table/data
apscale_blast -db PATH/TO/APSCALE_databases/MIDORI2_..._CO1_BLAST -q 0_tutorial_sequences.fasta -o blastn_0_tutorial_sequences
```
:::
::::

:::{tip}
For COI, you can also (or additionally) use **BOLDigger3** against the BOLD
database. See {doc}`../02_taxonomic_assignment/index` for which tool to use when.
:::

→ Details (thresholds, flags, GBIF validation): {doc}`../02_taxonomic_assignment/01_apscale_blast`

---

## Part B · From a taxonomy table to results

### Step 8 · Create a TTT project and import the tables

1. Open a **second** conda terminal (keep the first one, or close APSCALE-GUI
   with `Ctrl` + `C`) and start TaxonTableTools2:

   ```bash
   conda activate metabarcoding101
   taxontabletools2
   ```

2. In the sidebar under **📂 Working directory**, enter the path to your
   `APSCALE_projects` folder. Click **Create "TTT_projects" folder** if asked.
3. Open **➕ Create new project**, enter `tutorial`, click **⚙️ Create
   project** and select it as **Active project**.
4. Copy these two files into `TTT_projects/tutorial/Import` (**📂 Open folder**
   takes you there), then click **🔄 Refresh**:
   - `0_tutorial_sequence_read_table_part_1.xlsx` (read table)
   - `blastn_0_tutorial_sequences_taxonomy.xlsx` (taxonomy table)

:::{important}
The read table and the taxonomy table must belong together: **ESV read table
+ taxonomy of the ESV FASTA**, or **OTU read table + taxonomy of the OTU
FASTA**. Otherwise TTT reports that the hashes don't match.
:::

### Step 9 · Create and load the Taxon table

1. Open **🧬 Create Taxon Table**.
2. Read Table: select the read table, import format **APSCALE**.
3. Taxonomy Table: select the taxonomy table, import format **APSCALE**.
4. Name: `tutorial`, export format `.xlsx`. Click **🧬 Create Taxon Table**.
5. In the sidebar, select `tutorial_taxon_table.xlsx` and click **📥 Load Table**.

The **🏠 Home** page now shows the number of samples, ESVs, species and reads.
Open **📄 Taxon Table Editor** to look at the table and its second sheet, the
**Metadata Table**: TTT has split the sample names at `_` into columns
(`S6489Nr1` | `A`) and added empty columns for latitude, longitude and date
that you can fill in.

→ Details: {doc}`../03_data_analysis/01_taxontabletools2`

### Step 10 · Clean the table

Open **🛠️ Table Processing**. Each step creates a **new table** in
`TaXon_tables`. After each step, click **📥 Continue with "…"** to load it.

1. **Replicate Merging** – suffixes are auto-detected (`A`, `B`). Keep "present
   in at least **2** replicate(s)" and click **🔄 Merge Replicates**.
   → `tutorial_taxon_table_merged.xlsx` with 6 samples.
2. **Negative Controls** – the example data has none, so skip this. With your
   own data, select your controls and subtract them here.
3. **Taxonomic Filter** – e.g. keep only `Arthropoda` at phylum level, to remove
   non-target hits (bacteria, fungi, …) that COI primers also amplify.

:::{admonition} Order matters
:class: important
Recommended order: **replicate merging → negative control subtraction →
filters → (normalisation)**. Don't rarefy before merging replicates.
:::

→ Details on every option: {doc}`../03_data_analysis/03_ttt_table_processing`

### Step 11 · Analyse and plot

Try these pages with your cleaned table. Each plot is shown in the browser and
**saved automatically** as `.pdf` and interactive `.html` in your TTT project
folder, together with the data behind it.

| Page | Try this | You learn |
|------|----------|-----------|
| 🖥️ Basic Stats | just open it | reads and ESVs per sample, taxonomic resolution, top taxa |
| 📈 Read Proportions | Read Distribution, level *Order* | which groups dominate each sample |
| 📈 Read Proportions | Rarefaction | whether the sequencing depth was sufficient |
| 🌱 Alpha Diversity | Richness at *Species* level | how many species per sample |
| 🌎 Beta Diversity | PCoA, *Jaccard* | which samples have similar communities |
| 🧪 Sample Comparison | Venn diagram of 2–3 samples | shared and unique taxa |

→ Details: {doc}`../03_data_analysis/04_ttt_analyses`

### Step 12 · Export, archive and cite

- **Species list:** the cleaned Taxon table (`.xlsx`) is your main result. Open
  it in Excel, R or Python.
- **Archive:** keep the APSCALE project folder (settings file + project report)
  and the TTT project folder. Together they document every step.
- **Publish raw data:** the APSCALE analyze module prepares the
  {doc}`ENA upload <../03_data_analysis/02_apscale_data_analysis>`, and TTT
  converts your data for GBIF ({doc}`../03_data_analysis/05_ttt_external_data`).
- **Cite** the tools and the reference database you used: {doc}`../05_help/citation`.

🎉 **Done!** You have run the complete metabarcoding workflow. For your own
data, start again at step 2 – and read {doc}`05_sample_names` first.
