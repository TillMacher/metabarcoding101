# Demultiplexer3

[Demultiplexer3](https://github.com/DominikBuchner/demultiplexer3) sorts
paired-end Illumina reads into samples by the **inline tags**: short sequences
in front of the primers that label each sample.

**Input:** `.fastq.gz` file pairs (one pair per library) · **Output:** one
`.fastq.gz` pair per sample (`SampleName_r1.fastq.gz`, `SampleName_r2.fastq.gz`)

```text
 read:   AGTGAT GGGACTGGATGAAC…            ← tag + primer + DNA
         └ tag ┘└──── primer ────┘
```

Several samples can be sequenced in the same library as long as they carry
different **tag combinations** (forward tag + reverse tag). Demultiplexer3
reads the tags and writes each read to the file of its sample.

:::{note}
Used Demultiplexer2 before? Demultiplexer3 is its successor. The steps are the
same, and your existing primer sets still work: APSCALE-GUI offers to copy them
with one click (**📥 Copy primer sets from Demultiplexer2**).
:::

Demultiplexing has three steps:

1. **Primer set** – which primers and tags exist
2. **Tagging scheme** – which tag combination in which file is which sample
3. **Demultiplex**

## Step 1: Create a primer set

A *primer set* is an Excel file describing the primers and tags. You can reuse
it for every project with the same primers.

::::{tab-set}
:::{tab-item} GUI
Page **🔀 Demultiplexing** → **➕ Create new primer set**: enter a name and the
number of primers and click **⚙️ Create primer set**. The Excel file opens. It is
saved in `APSCALE_primersets`; to open it again, click **📄 Open selected primer
set**.
:::
:::{tab-item} Command line
```bash
cd PATH/TO/APSCALE_projects
demultiplexer3 create_primerset --name fwhF2-fwhR2n --n_primers 2
```

The primer set is saved to the **current folder** as
`fwhF2-fwhR2n_primerset.xlsx`. Run all commands on this page from the same folder.
:::
::::

`--name`
: Name of the primer set, e.g. `fwhF2-fwhR2n`.

`--n_primers`
: Number of **tagged primers** per direction, i.e. the number of rows in the
  tag sheets. Example: 2 forward tags and 2 reverse tags → `2`.

Fill in the three sheets and save the file:

| Sheet | What to enter | Example |
|-------|---------------|---------|
| `general_information` | forward and reverse primer (5'→3', without tags) | `GGDACWGGWTGAACWGTWTAYCCHCC` / `GTRATWGCHCCDGCTARWACWGG` |
| `forward_tags` | name and sequence of each forward tag | `fwh_F1` · `AGTGAT` |
| `reverse_tags` | name and sequence of each reverse tag | `fwh_R1` · `GCAT` |

:::{tip}
Enter **only the tag** (the bases in front of the primer). Tags may have
different lengths and may contain ambiguous bases – Demultiplexer3 extends them
with primer bases until all tag combinations differ clearly from each other.
:::

:::{important}
Don't use a hyphen (`-`) in the tag **names** (`fwh_F1`, not `fwh-F1`).
Demultiplexer3 uses it to separate the forward and reverse tag.
:::

## Step 2: Create a tagging scheme

The *tagging scheme* links each file pair and tag combination to a sample name.

::::{tab-set}
:::{tab-item} GUI
Switch on **➕ Create new tagging scheme**, enter a name, select the used tag
combinations (e.g. `1- 1`, `2- 2`) and click **Save tagging scheme**. The file
is saved in `APSCALE_tagging_schemes` and opens in Excel.
:::
:::{tab-item} Command line
```bash
demultiplexer3 create_tagging_scheme --name tutorial --data_dir tutorial_apscale/01_raw_data/data --primerset_path fwhF2-fwhR2n_primerset.xlsx
```

Press Enter to see the tags, then type the combinations used as line numbers in
the format `fwd-rev,fwd-rev`, e.g. `1-1,2-2`. The tagging scheme is saved **next to
the raw data** as `tutorial_tagging_scheme.xlsx`.
:::
::::

Open the tagging scheme and **enter a sample name in every cell** that was
used. Leave unused cells empty, and don't change the first four columns (file
paths and names).

| … | forward file name | reverse file name | fwh_F1-fwh_R1 | fwh_F2-fwh_R2 |
|---|-------------------|-------------------|---------------|---------------|
| … | `S6489Nr1_1.fastq.gz` | `S6489Nr1_2.fastq.gz` | `S6489Nr1_A` | `S6489Nr1_B` |
| … | `S6489Nr2_1.fastq.gz` | `S6489Nr2_2.fastq.gz` | `S6489Nr2_A` | `S6489Nr2_B` |

:::{important}
The sample names you enter here are used for the rest of the workflow. Follow
the rules in {doc}`../00_getting-started/05_sample_names`. Every name may be used
**only once**: Demultiplexer3 stops if it finds duplicates.
:::

:::{note}
The tagging scheme contains the paths to the raw files. If you move the raw files
afterwards, create a new tagging scheme.
:::

## Step 3: Demultiplex

::::{tab-set}
:::{tab-item} GUI
Select primer set and tagging scheme and click **🔀 Begin demultiplexing**.
The output goes to `02_demultiplexing/data`. With **Move raw files to
'processed'** ticked, the raw files are moved to `01_raw_data/processed`
afterwards. **Remove tag sequences from the reads** is ticked by default; keep it.
:::
:::{tab-item} Command line
```bash
demultiplexer3 demultiplex --primerset_path fwhF2-fwhR2n_primerset.xlsx --tagging_scheme_path tutorial_apscale/01_raw_data/data/tutorial_tagging_scheme.xlsx --output_dir tutorial_apscale/02_demultiplexing/data --trim
```

`--trim` removes the tags from the reads (the primers are kept).
:::
::::

Demultiplexer3 reports how many reads matched a tag combination for each input
file pair, and how many reads were written per sample. Unmatched reads are
discarded.

```text
S6489Nr1_1.fastq.gz - S6489Nr1_2.fastq.gz: 96,932 of 104,595 sequences matched the provided tag sequences (92.67 %)
S6489Nr1_A: 49,272 reads written
S6489Nr1_B: 47,660 reads written
```

What is a good match rate?

| Match rate | Meaning |
|------------|---------|
| > 80 % | 👍 normal |
| 50–80 % | OK; check the primer set if all files are in this range |
| < 50 % | ⚠️ check the tag sequences, the tag combinations and the primers |

:::{dropdown} 🔧 Advanced: what happens to unmatched reads?
Unmatched reads are discarded, but Demultiplexer3 logs the most frequent tag
combinations it found instead: `unmatched_logfile.xlsx` in the output folder, one
sheet per file pair with the tag names, tag sequences and read counts. The top
five are also shown in the terminal.

- **Both tag names are known**, with many reads: the combination is missing in
  your tagging scheme, or it is a tag jump.
- **No or only one tag name is known:** usually sequencing errors in the tag. With
  very many reads: check the tag sequences in the primer set.
:::

:::{dropdown} 🔧 Advanced: more options on the command line

| Option | Default | Meaning |
|--------|---------|---------|
| `--trim` | off | remove the tags from the reads |
| `--min_dist` | 2 | minimum number of differences between two tag combinations. Tags that are too similar are extended with primer bases |
| `--workers` | all cores minus 2 | number of files processed at the same time |
:::

## Next step

Continue with {doc}`02_apscale`. If you used the command line, make sure the
demultiplexed files are in `02_demultiplexing/data` of your APSCALE project.
