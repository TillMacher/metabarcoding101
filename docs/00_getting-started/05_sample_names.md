# Plan your sample names

Sample names do a lot of work in this workflow. APSCALE and TaxonTableTools2 use
them to find file pairs, merge replicates, recognise negative controls and
create the metadata table. **Five minutes of planning here saves hours later.**

## The recommended pattern

```text
Site_Date_Replicate        e.g.  Lahn01_2025-05-12_A
NC_Type_Replicate          e.g.  NC_extraction_A
```

| Part | Why |
|------|-----|
| Fields separated by `_` | TTT splits the name at `_` into metadata columns (site, date, …) |
| Replicate ID **last** (`_A`, `_B`, …) | APSCALE and TTT take the text after the **last** `_` as the replicate |
| Negative controls start with `NC_` | APSCALE and TTT recognise them by this prefix |

The sequencing files then look like this:

```text
Lahn01_2025-05-12_A_R1.fastq.gz    Lahn01_2025-05-12_A_R2.fastq.gz
Lahn01_2025-05-12_B_R1.fastq.gz    Lahn01_2025-05-12_B_R2.fastq.gz
NC_extraction_A_R1.fastq.gz        NC_extraction_A_R2.fastq.gz
```

## Rules

1. **Use only letters, numbers, `-` and `_`.** No spaces, no dots inside the
   name, no special characters (ä, ö, é, /, #, …).
2. **Paired-end files differ only in the read number:** `Sample_R1.fastq.gz`
   and `Sample_R2.fastq.gz` (or `Sample_1.fastq.gz` / `Sample_2.fastq.gz`).
   APSCALE removes this last part, so the sample is called `Sample`.
3. **Don't start a field sample with `NC_`.** Everything that starts with the
   negative control prefix is treated as a control.
4. **Names must be unique, also ignoring upper/lower case** (`Site1_A` and
   `site1_A` are not allowed together).
5. `hash`, `sequence` and `sequence_idx` are reserved and can't be sample names.
6. Use the **same number of fields** for all samples, if possible. Then the
   metadata columns in TTT line up nicely.

:::{tip}
Using dates? Write them as `YYYY-MM-DD` (`2025-05-12`) so they sort correctly.
:::

## Replicates and negative controls – what happens to them?

Replicates
: PCR or extraction replicates of the same sample: `Site1_A`, `Site1_B`.
  During **replicate merging**, only sequences found in at least *n* replicates
  (default: 2) are kept, and the reads are summed up. This removes sporadic
  contamination and PCR artefacts. The result is called `Site1`.

Negative controls
: Samples without template DNA (extraction blanks, PCR blanks, field blanks).
  During **negative control removal**, the reads of each sequence found in the
  controls are subtracted from all samples, and the controls are then removed.

You can do both either in **APSCALE** (during read processing) or later in
**TaxonTableTools2** (on the Taxon table). Which one to choose is explained in
{doc}`../03_data_analysis/03_ttt_table_processing`.

:::{dropdown} 🔧 Advanced: several replicate levels
If you have, e.g., two extraction replicates with two PCR replicates each, name
the samples `Site1_E1_P1`, `Site1_E1_P2`, `Site1_E2_P1`, `Site1_E2_P2`.
APSCALE can merge in several steps: add a **second row** to the
`09_replicate_merging` sheet of the settings file. Row 1 merges the PCR
replicates (`Site1_E1`, `Site1_E2`), row 2 then merges the extraction
replicates (`Site1`). Each row has its own delimiter and minimum presence.
:::

:::{dropdown} 🔧 Advanced: renaming samples later
Got stuck with bad names? You can still rename samples in TTT
(**🔁 Table Conversion → Rename Samples**) or edit the metadata table in the
**📄 Taxon Table Editor**. It is easier, though, to rename the `.fastq.gz`
files before you start APSCALE.
:::

## Next step

{doc}`06_complete_workflow`
