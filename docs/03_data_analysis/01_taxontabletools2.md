# TaxonTableTools2: getting started

[TaxonTableTools2](https://github.com/TillMacher/TaxonTableTools2) (TTT) is a
graphical app to analyse and visualise DNA metabarcoding data – no programming
required. It works with the output of APSCALE, APSCALE-blast and BOLDigger3, or
any other pipeline that produces tables in the same format.

**Input:** read table + taxonomy table · **Output:** Taxon tables (`.xlsx`),
interactive plots (`.pdf` + `.html`) and result tables, all in your TTT project
folder

:::{warning}
TTT is under active development. Check your results carefully and
[report bugs](https://github.com/TillMacher/TaxonTableTools2/issues).
:::

## 1. Start TTT

```bash
conda activate metabarcoding101
taxontabletools2
```

The interface opens in your web browser. The **🏠 Home** page contains a short
built-in tutorial.

## 2. Create or select a project

In the sidebar:

1. **📂 Projects folder:** click **📂 Select projects folder** and select your
   `APSCALE_projects` folder (the same as in APSCALE-GUI). You can
   also select an existing `TTT_projects` folder or a single project. No TTT projects
   yet? Click **➕ Create "TTT_projects" here**.
2. **🗂️ Project:** select a project, or create one under **➕ Create new
   project**.
3. **📂 Open folder** opens the project folder; click **🔄 Refresh** after you
   have copied new files into it.

```text
TTT_projects/
└── My_project/
    ├── Import/          ← put your read and taxonomy tables here
    ├── TaXon_tables/    ← Taxon tables created by TTT (every version)
    └── …                ← plots and results, one folder per module (created automatically)
```

## 3. Import your data

Copy the **read table** and the **taxonomy table** into the `Import` folder.
Supported formats: `.xlsx` and `.parquet.snappy`.

| | ESVs | OTUs |
|---|---|---|
| Read table (APSCALE, `11_read_table/data`) | `0_NAME_sequence_read_table_part_1.xlsx` | `1_NAME_group_read_table_part_1.xlsx` |
| Taxonomy (APSCALE-blast) | `blastn_0_NAME_sequences_taxonomy.xlsx` | `blastn_1_NAME_groups_taxonomy.xlsx` |
| Taxonomy (BOLDigger3) | `0_NAME_sequences_identification_result.xlsx` | `1_NAME_groups_identification_result.xlsx` |

:::{important}
Read table and taxonomy table must contain **exactly the same hashes**. Always
combine ESV read table + ESV taxonomy, or OTU read table + OTU taxonomy.
:::

:::{tip}
Your read table was split into several parts (`part_1`, `part_2`, …)? Use the
`.parquet.snappy` read table instead – it always contains all samples.
:::

## 4. Create a Taxon table

Open **🧬 Create Taxon Table**:

1. **Read Table:** select your read table · import format **APSCALE**.
2. **Taxonomy Table:** select your taxonomy table · import format **APSCALE**
   (for APSCALE-blast) or **BOLDigger** (for BOLDigger3).
3. **Output:** enter a name and choose `.xlsx` (or `.h5` for very large
   tables). Click **🧬 Create Taxon Table**.

TTT combines both tables into `TaXon_tables/NAME_taxon_table.xlsx`.

## 5. Load the table

In the sidebar under **📄 Taxon Table**, select the table and click **📥 Load
Table**. The Home page now shows the number of samples, ESVs/OTUs, species and
reads.

:::{note}
Every processing step creates a **new version** of the table (e.g.
`…_taxon_table_merged.xlsx`). Click **📥 Continue with "…"** after a step, or
load the new table in the sidebar. Your original table is never changed.
:::

## The Taxon table format

The Taxon table has two sheets.

**Sheet 1 – "Taxon Table"**: one row per ESV/OTU

| Hash | Kingdom | Phylum | … | Species | Similarity | … *(further taxonomy columns, traits)* | Seq | Sample 1 | Sample 2 | … |
|------|---------|--------|---|---------|------------|---|-----|----------|----------|---|

Everything after the `Seq` column is a sample.

**Sheet 2 – "Metadata Table"**: one row per sample

| Samples | Latitude | Longitude | Date | 1 | 2 | … |
|---------|----------|-----------|------|---|---|---|
| `Lahn01_2025-05-12_A` | | | | `Lahn01` | `2025-05-12` | … |

TTT splits each sample name at `_` into extra columns, and adds empty
`Latitude`, `Longitude` and `Date` columns. **Metadata columns are what you
group, colour and compare by** in the analyses, so it is worth filling them in.

## 6. Edit tables and add metadata

Open **📄 Taxon Table Editor** to edit the Taxon table or the Metadata table
directly in the browser – e.g. add coordinates, sampling dates, habitat types
or rename the automatic columns (`1` → `Site`). Changes are saved only when you
click **💾 Apply Changes To File** (the active table file is overwritten).

:::{tip}
For many samples, it's easier to fill in the Metadata Table sheet in Excel:
open the table file (**📄 Open active table** in the sidebar), edit the second
sheet, save, close Excel and reload the table in TTT.
:::

## 7. Plot settings

Open **⚙️ Settings** to change the look of all plots: layout template, colours
(colour sequence and colour scale), font size, grid lines and the size of
exported plots. A live example plot shows the result. Click **💾 Save
Settings** to keep them for your next session.

## 8. Basic stats

**🖥️ Basic Stats** gives you a first overview: reads and ESVs/OTUs per sample,
the taxonomic resolution (how many ESVs are assigned down to species, genus, …)
and the most frequent taxa. Look here first – samples with very few reads or a
poor taxonomic resolution stand out immediately.

## Where are my results?

All plots are saved automatically as `.pdf` and interactive `.html`, together
with a table of the underlying data, in a subfolder of your TTT project named
after the module. Processed Taxon tables are saved in `TaXon_tables`.

## Next step

{doc}`03_ttt_table_processing`
