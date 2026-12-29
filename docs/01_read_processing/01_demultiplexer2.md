# Demultiplexer2

[Demultiplexer2](https://github.com/DominikBuchner/demultiplexer2) sorts
paired-end Illumina reads into samples by the **inline tags**: short sequences
in front of the primers that label each sample.

**Input:** `.fastq.gz` file pairs (one pair per library) · **Output:** one
`.fastq.gz` pair per sample (`SampleName_r1.fastq.gz`, `SampleName_r2.fastq.gz`)

```text
 read:   AGTGAT GGGACTGGATGAAC…            ← tag + primer + DNA
         └ tag ┘└──── primer ────┘
```

Several samples can be sequenced in the same library as long as they carry
different **tag combinations** (forward tag + reverse tag). Demultiplexer2
reads the tags and writes each read to the file of its sample.

:::{note}
Demultiplexer2 has a successor,
[demultiplexer3](https://github.com/DominikBuchner/demultiplexer3), which works
the same way. The `metabarcoding101` environment contains both versions;
APSCALE-GUI 4.1 uses Demultiplexer3.
:::

Demultiplexing has three steps:

1. **Primer set** – which primers and tags exist
2. **Tagging scheme** – which tag combination in which file is which sample
3. **Demultiplex**

## Step 1: Create a primer set

A *primer set* is an Excel file describing the primers and tags. It is stored
inside the Demultiplexer2 installation, so you can reuse it for every project
with the same primers.

::::{tab-set}
:::{tab-item} GUI
Page **🔀 Demultiplexing** → **➕ Create new primer set**: enter a name and the
number of primers, click **⚙️ Create primer set**, then **📄 Open selected
primer set**.
:::
:::{tab-item} Command line
```bash
demultiplexer2 create_primerset --name fwhF2-fwhR2n --n_primers 2
```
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
different lengths and may contain ambiguous bases – Demultiplexer2 extends them
with primer bases until they are unique.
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
demultiplexer2 create_tagging_scheme --name tutorial --data_dir PATH/TO/RAW_DATA --primerset_path PATH/TO/fwhF2-fwhR2n_primerset.xlsx
```

Demultiplexer2 shows the tags and asks for the combinations used, as line
numbers in the format `fwd-rev,fwd-rev`, e.g. `1-1,2-2`. The tagging scheme
is saved to the current folder.
:::
::::

Open the tagging scheme and **enter a sample name in every cell** that was
used. Leave unused cells empty.

| forward file name | reverse file name | fwh_F1-fwh_R1 | fwh_F2-fwh_R2 |
|-------------------|-------------------|---------------|---------------|
| `S6489Nr1_1.fastq.gz` | `S6489Nr1_2.fastq.gz` | `S6489Nr1_A` | `S6489Nr1_B` |
| `S6489Nr2_1.fastq.gz` | `S6489Nr2_2.fastq.gz` | `S6489Nr2_A` | `S6489Nr2_B` |

:::{important}
The sample names you enter here are used for the rest of the workflow. Follow
the rules in {doc}`../00_getting-started/05_sample_names`.
:::

## Step 3: Demultiplex

::::{tab-set}
:::{tab-item} GUI
Select primer set and tagging scheme and click **🔀 Begin demultiplexing**.
The output goes to `02_demultiplexing/data`. With **Move raw files to
'processed'** ticked, the raw files are moved to `01_raw_data/processed`
afterwards.
:::
:::{tab-item} Command line
```bash
demultiplexer2 demultiplex --primerset_path PATH/TO/PRIMERSET.xlsx --tagging_scheme_path PATH/TO/TAGGING_SCHEME.xlsx --output_dir tutorial_apscale/02_demultiplexing/data
```
:::
::::

Demultiplexer2 reports how many reads matched a tag combination for each input
file pair. Unmatched reads are discarded.

```text
08:58:58: S6489Nr1_1.fastq.gz - S6489Nr1_2.fastq.gz: … of … sequences matched the provided tag sequences (… %)
```

What is a good match rate?

| Match rate | Meaning |
|------------|---------|
| > 80 % | 👍 normal |
| 50–80 % | OK; check the primer set if all files are in this range |
| < 50 % | ⚠️ check the tag sequences, the tag combinations and the primers |

:::{dropdown} 🔧 Advanced: what happens to unmatched reads?
Unmatched reads are discarded, but Demultiplexer2 logs which tag combinations
it found instead: `unmatched_logfile.xlsx` in the output folder, one sheet per
file pair with the columns `forward_tag`, `reverse_tag` and `count`. If a
large number of reads carries a combination that is not in your tagging
scheme, you probably forgot a combination or swapped forward and reverse tags.
:::

## Next step

Continue with {doc}`02_apscale`. If you used the command line, make sure the
demultiplexed files are in `02_demultiplexing/data` of your APSCALE project.
