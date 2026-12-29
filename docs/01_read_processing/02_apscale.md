# APSCALE

[APSCALE](https://github.com/DominikBuchner/apscale) (**A**dvanced **P**ipeline
for **S**imple yet **C**omprehensive **A**na**L**ys**E**s of DNA metabarcoding
data) turns demultiplexed reads into read tables. It runs all common
processing steps and is configured through **one Excel settings file**.

**Input:** demultiplexed `.fastq.gz` files · **Output:** read tables for ESVs
and OTUs (`.xlsx` + `.parquet`), sequences (`.fasta`), a read data store
(`.duckdb`), log files and a project report

APSCALE uses [vsearch](https://github.com/torognes/vsearch),
[cutadapt](https://github.com/marcelm/cutadapt) and
[swarm](https://github.com/torognes/swarm) in the background.

:::{seealso}
All settings in full detail: the
[APSCALE manual (PDF)](https://github.com/DominikBuchner/apscale/blob/main/manual/apscale_manual.pdf).
The GUI version of this page: {doc}`../04_apscale_gui/01_read_processing`.
:::

## 1. Create a project

::::{tab-set}
:::{tab-item} GUI
Sidebar → **➕ Create new project** → enter a name → **⚙️ Create project**.
:::
:::{tab-item} Command line
Go to your projects folder and run:

```bash
apscale --create_project NAME
```
:::
::::

This creates a project folder with one subfolder per processing step:

```text
NAME_apscale
├── 01_raw_data/data           ← raw data, not yet demultiplexed
├── 02_demultiplexing/data     ← demultiplexed data = APSCALE input
├── 03_PE_merging
├── 04_primer_trimming
├── 05_quality_filtering
├── 06_dereplication
├── 07_denoising
├── 08_swarm_clustering
├── 09_replicate_merging
├── 10_nc_removal
├── 11_read_table/data         ← results
├── 12_analyze/data            ← results of the analyze module
└── Settings_NAME.xlsx
```

## 2. Add your data

Copy your **demultiplexed** `.fastq.gz` files into `02_demultiplexing/data`.

- APSCALE works with **compressed** (`.gz`) files only.
- The two files of a pair must differ only in the read number:
  `Site1_A_R1.fastq.gz` / `Site1_A_R2.fastq.gz`. The sample is then called
  `Site1_A`.
- Files ending in `.fq.gz` are detected by the GUI and can be renamed with one click.

## 3. Configure the settings

Open `Settings_NAME.xlsx` (or the **🧬 APSCALE** page of the GUI, which shows
the same settings). The file has one sheet per step.

**You must set these four values yourself:**

| Sheet | Setting | Meaning |
|-------|---------|---------|
| `04_primer_trimming` | `P5 Primer (5' - 3')` | forward primer |
| `04_primer_trimming` | `P7 Primer (5' - 3')` | reverse primer |
| `05_quality_filtering` | `min length` | shortest expected fragment **without primers** |
| `05_quality_filtering` | `max length` | longest expected fragment **without primers** |

:::{tip}
Don't know the fragment length? Use the expected length of your marker
± 10 bp (e.g. fwhF2/fwhR2n: 205 bp → 195–215). For markers with variable
length (e.g. ITS, 12S), set a wider range.
:::

All other settings have sensible defaults. They are explained step by step in
section 5.

:::{warning}
**Close the settings file in Excel before you start a run.** APSCALE can't read
or write files that are open in Excel.
:::

## 4. Run APSCALE

::::{tab-set}
:::{tab-item} GUI
Page **🧬 APSCALE** → **2) Run APSCALE** → choose a mode → **▶️ Start raw data
analysis**.

Basic mode
: all steps **except** replicate merging and negative control removal.

Complete mode
: all steps that are switched on in the settings.

Single modules
: select a module and choose **Run selected module only** or **Run all
  following modules**.
:::
:::{tab-item} Command line
Run the complete pipeline from inside the project folder:

```bash
apscale --run_apscale
```

or from anywhere, by giving the project path:

```bash
apscale --run_apscale PATH/TO/NAME_apscale
```

Each step can also be run on its own (optionally followed by the project path):

| Command | Step |
|---------|------|
| `apscale --pe_merging` | Paired-end merging |
| `apscale --primer_trimming` | Primer trimming |
| `apscale --quality_filtering` | Quality filtering |
| `apscale --dereplication` | Dereplication |
| `apscale --denoising` | Denoising (ESVs) |
| `apscale --swarm_clustering` | Swarm clustering |
| `apscale --replicate_merging` | Replicate merging |
| `apscale --nc_removal` | Negative control removal |
| `apscale --generate_read_table` | Read table + OTUs |

Steps that are switched off in the settings (`perform … = False`) are skipped.
Run `apscale -h` to see all options.
:::
::::

Follow the progress in the terminal. The example dataset takes a few minutes;
large datasets can take hours.

## 5. What happens in each step

Each step reads the output of the previous one, writes its own output to
`<step>/data` and adds a sheet to the project report.

### PE merging (`03_PE_merging`)

Forward (R1) and reverse (R2) reads overlap in the middle of the fragment and
are merged into one sequence (vsearch `--fastq_mergepairs`).

| Setting | Default | Meaning |
|---------|---------|---------|
| `maxdiffpct` | 25 | max. % of mismatches in the overlap |
| `maxdiffs` | 199 | max. number of mismatches in the overlap |
| `minovlen` | 5 | minimum overlap length |

### Primer trimming (`04_primer_trimming`)

Removes the primers – and everything in front of them, e.g. tags – with
cutadapt. **Reads without both primers are discarded.**

| Setting | Default | Meaning |
|---------|---------|---------|
| `P5 Primer` / `P7 Primer` | – | your primers, 5'→3' (ambiguous bases like `W`, `Y` are allowed) |
| `anchoring` | `False` | `True` = primers must be at the very start/end of the read. Use only if your reads contain no tags or spacers. |

### Quality filtering (`05_quality_filtering`)

Removes low-quality reads and reads with unexpected length (vsearch
`--fastq_filter`).

| Setting | Default | Meaning |
|---------|---------|---------|
| `maxEE` | 1 | maximum number of expected errors per read. 1 = on average ≤ 1 wrong base |
| `min length` / `max length` | – | allowed fragment length without primers |

### Dereplication (`06_dereplication`)

Identical sequences are collapsed into one, keeping track of how often they
occurred (vsearch `--fastx_uniques`).

| Setting | Default | Meaning |
|---------|---------|---------|
| `minimum sequence abundance` | 1 | sequences occurring less often are discarded |

### Denoising (`07_denoising`) → ESVs

Removes sequencing errors and keeps only the true sequences, the **ESVs**
(vsearch `--cluster_unoise`). Chimeras are removed afterwards
(`--uchime3_denovo`). Each sample is denoised on its own, so adding new samples
later doesn't change existing results. Each ESV gets a unique ID, the
**hash** (SHA3-256 of the sequence): the same sequence has the same hash in
every project.

| Setting | Default | Meaning |
|---------|---------|---------|
| `perform denoising` | `True` | switch off only if you use swarm instead |
| `alpha` | 2 | how strictly similar, rare sequences are treated as errors (lower = stricter) |
| `threshold type` | `absolute` | how the minimum abundance of an ESV is chosen (see below) |
| `size threshold [absolute nr / %]` | 4 | the value for `absolute` or `relative` |

Threshold types:

absolute
: ESVs must have at least *n* reads in a sample (default 4).

relative
: ESVs must have at least *x* % of the sample's reads (e.g. `0.01`).

power law
: APSCALE fits a power-law curve to the read distribution of each sample and
  sets the threshold where noise starts to dominate (never below 4; falls back
  to 4 if the curve doesn't fit). A data-driven alternative to fixed thresholds.

### Swarm clustering (`08_swarm_clustering`, optional)

An alternative to denoising: sequences are clustered with swarm (`d = 1`,
fastidious). The results are generally similar to denoising. Default: off.

### Replicate merging (`09_replicate_merging`, optional)

Merges replicates of the same sample, e.g. `Site1_A` + `Site1_B` → `Site1`.

| Setting | Default | Meaning |
|---------|---------|---------|
| `perform replicate merging` | `True` | skipped in basic mode |
| `replicate delimiter` | `_` | the text after the **last** delimiter is the replicate ID |
| `minimum replicate presence` | 2 | an ESV must be found in at least this many replicates to be kept |

### Negative control removal (`10_nc_removal`, optional)

| Setting | Default | Meaning |
|---------|---------|---------|
| `perform nc removal` | `True` | skipped in basic mode |
| `negative control prefix` | `NC_` | samples whose name starts with this are negative controls |

For each sequence, APSCALE takes the **highest** read number found in any
negative control and subtracts it from every sample. Sequences that drop to
0 reads are removed. The negative controls are not written to the read table.

### Read table (`11_read_table`)

Builds the read tables and the OTUs (called *sequence groups*): ESVs are
clustered with a fixed similarity threshold.

| Setting | Default | Meaning |
|---------|---------|---------|
| `generate read table` | `True` | write the read tables (FASTA files are always written) |
| `sequence group threshold` | 0.97 | similarity for OTU clustering (0.97 = 97 %) |

:::{dropdown} 🔧 Advanced: general settings (`0_general_settings`)
`cores to use`
: Default: all CPU cores − 2. Lower it if you need your computer for other work.

`compression level`
: gzip level of the intermediate files. Default 6. Higher = smaller files but
  slower, lower = faster but bigger.
:::

:::{dropdown} 🔧 Advanced: replicates and controls in APSCALE or in TTT?
Both work. **APSCALE** works on the sequences of each sample before the read
table is built and is convenient for large standardised projects.
**TaxonTableTools2** works on the finished table: you can compare the table
before and after, try different options (e.g. subtract the sum, maximum or
mean of the controls) and keep the raw replicates. For beginners we recommend
**basic mode + TTT**.

Several replicate levels (e.g. extraction and PCR replicates) can be merged in
APSCALE by adding more rows to the `09_replicate_merging` sheet (see
{doc}`../00_getting-started/05_sample_names`).
:::

:::{dropdown} 🔧 Advanced: re-running single steps
If you change a setting, run that step **and all following steps** again (GUI:
**Run all following modules**). Earlier steps don't need to be repeated – e.g.
after changing the OTU threshold, only run `--generate_read_table`.
:::

## 6. Outputs

All results are in `11_read_table/data`. The file names start with `0_` for
ESVs (*sequences*) and `1_` for OTUs (*groups*):

| File | Content |
|------|---------|
| `0_NAME_sequences.fasta` | ESV sequences → {doc}`taxonomic assignment <../02_taxonomic_assignment/index>` |
| `0_NAME_sequence_read_table_part_1.xlsx` | ESV read table (`hash`, `sequence`, one column per sample) |
| `0_NAME_sequence_read_table.parquet.snappy` | the same table as Parquet |
| `1_NAME_groups.fasta` | OTU sequences |
| `1_NAME_group_read_table_part_1.xlsx` | OTU read table |
| `1_NAME_group_read_table.parquet.snappy` | the same table as Parquet |
| `NAME_read_data_storage.duckdb` | read data store for the {doc}`analyze module <../03_data_analysis/02_apscale_data_analysis>` |

`11_read_table/Logfile_11_read_table_part_1.xlsx` shows which ESVs belong to
which OTU.

:::{note}
**Large datasets:** Excel tables are limited in size. If there are too many
samples, the read table is split into `part_1`, `part_2`, … With more than
1 million sequences, only the Parquet file is written. TaxonTableTools2 reads
both formats.
:::

## 7. Check the project report

`Project_report_NAME.xlsx` in the project folder has one sheet per step with
the number of reads before and after the step, per sample. Check it every
time:

| Step | What to look for | If it looks wrong… |
|------|------------------|--------------------|
| PE merging | usually > 80 % merged | reads too short to overlap? Check `minovlen` / read length |
| Primer trimming | most reads keep their primers | wrong primers, or primers entered in the wrong direction |
| Quality filtering | most reads pass | wrong `min length` / `max length`; poor sequencing quality |
| Denoising | some reads are lost (errors, rare variants) | many samples with very few reads left: check earlier steps |
| All steps | samples with far fewer reads than others | failed PCR or library; consider removing them later in TTT |

## Next step

{doc}`Taxonomic assignment <../02_taxonomic_assignment/index>`
