# Read processing

![APSCALE-GUI main window](https://raw.githubusercontent.com/TillMacher/apscale_gui/master/_figures/Apscale_gui_2.png)

## 🔀 Demultiplexing

Only needed if your reads are in `01_raw_data/data` (not yet demultiplexed).
The page has three parts:

**1) Primer set**
: Select an existing primer set, or create a new one under **➕ Create new
  primer set** (name + number of primers). Click **📄 Open selected primer set**
  and fill in the primers and tags in Excel.

**2) Tagging scheme**
: Select an existing tagging scheme, or switch on **➕ Create new tagging
  scheme**: enter a name, select the tag combinations used, click **Save
  tagging scheme**. The Excel file opens: enter a sample name for every used
  tag combination and file pair, and save it.

**3) Run Demultiplexer3**
: Click **🔀 Begin demultiplexing**. The output is written to
  `02_demultiplexing/data`. If **Move raw files to 'processed'** is ticked, the
  raw files are moved to `01_raw_data/processed`. Keep **Remove tag sequences
  from the reads** ticked.

How to fill in primer sets and tagging schemes, with an example:
{doc}`../01_read_processing/01_demultiplexer3`.

## 🧬 APSCALE

![APSCALE-GUI raw data processing](https://raw.githubusercontent.com/TillMacher/apscale_gui/master/_figures/Apscale_gui_3.png)

**1) Settings**

The settings are grouped in boxes, one per processing step. Most can stay at
their defaults. You **must** fill in:

- **🧬 Primer trimming:** P5 primer (forward) and P7 primer (reverse), 5'→3'
- **📉 Quality filtering:** minimum and maximum length (fragment without primers)

The settings are written to the project's `Settings_NAME.xlsx` **when you
start the analysis**. **📄 Open settings file** opens it in Excel.

**2) Run APSCALE**

Run apscale (basic mode)
: Runs all modules **except** replicate merging and negative control removal.
  Recommended if you want to do these steps in TaxonTableTools2.

Run apscale (complete mode)
: Runs all modules that are switched on. Check that the **replicate delimiter**
  and the **negative control prefix** match your sample names
  ({doc}`../00_getting-started/05_sample_names`).

Single modules
: Select a module and choose **Run selected module only** or **Run all
  following modules** (e.g. after changing a setting).

Click **▶️ Start raw data analysis** and follow the progress in the terminal.
The read tables and FASTA files are written to `11_read_table/data`.

What every setting means, which files you get and how to check the project
report: {doc}`../01_read_processing/02_apscale`.

:::{note}
The **sequence group threshold** (OTU clustering) must be below 1, e.g. `0.97`.
ESVs are always created as well.
:::

## Next step

{doc}`02_taxonomic_assignment`
