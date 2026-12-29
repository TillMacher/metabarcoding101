# Overview

**Goal:** give each ESV/OTU a taxonomic name by comparing its sequence to a
reference database.

**Input:** a `.fasta` file from `11_read_table/data` (`0_…_sequences.fasta`
for ESVs or `1_…_groups.fasta` for OTUs) · **Environment:** `conda activate metabarcoding101`

| Tool | Reference database | Runs | Best for |
|------|--------------------|------|----------|
| {doc}`01_apscale_blast` | local databases: MIDORI2, SILVA, PR2, UNITE, Diat.barcode, plant databases, your own | on your computer, offline | any marker; fast; reproducible |
| {doc}`02_boldigger3` | BOLD Systems v5 | online (BOLD identification engine) | COI of animals; also plants and fungi |

## Which tool should I use?

| Marker / group | Recommendation |
|----------------|----------------|
| COI – invertebrates, insects | **BOLDigger3** (BOLD has the most COI references) and/or APSCALE-blast with **MIDORI2 COI** |
| 12S / 16S – fish, vertebrates | APSCALE-blast with **MIDORI2** (12S = `srRNA`, 16S = `lrRNA`) |
| 16S – bacteria | APSCALE-blast with **SILVA** |
| 18S – protists, eukaryotes | APSCALE-blast with **PR2** or **SILVA** |
| ITS – fungi | APSCALE-blast with **UNITE** |
| rbcL – diatoms | APSCALE-blast with **Diat.barcode** |
| ITS2 / trnL – plants | APSCALE-blast with the **ITS2 plant** or **CRUX trnL** database |
| your own reference sequences | APSCALE-blast with a **custom database** (`apscale_blast dbcreator`) |

:::{tip}
**Combine databases** to fill gaps: APSCALE-blast can re-BLAST all sequences
without a good species-level hit against a second database, e.g. a regional
reference library (`-db2`, see {doc}`01_apscale_blast`).
:::

## Similarity thresholds – the key idea

Both tools assign a name only as far as the similarity to the best reference
allows. Roughly:

| Similarity to best reference | Assigned down to |
|------------------------------|------------------|
| ≥ 97–98 % | species |
| ≥ 95 % | genus |
| ≥ 90 % | family |
| ≥ 85–87 % | order |
| lower | class or higher |

So a sequence with 96 % similarity to *Baetis rhodani* is reported as
*Baetis* (genus), not as the species. The exact values differ between tools and
can be changed.

## Check before you continue

- **Similarity:** how many ESVs reached species level? Many low similarities
  can mean an incomplete database for your region or group.
- **Flags:** ambiguous assignments are flagged (APSCALE-blast `F1`–`F8`,
  BOLDigger3 `1`–`5`). Check flagged species before you report them.
- **Plausibility:** does the species occur in your region? The GBIF validation
  of APSCALE-blast (or TTT) checks this automatically.

:::{seealso}
Prefer a graphical interface? See {doc}`../04_apscale_gui/02_taxonomic_assignment`.
:::
