# BOLDigger3

[BOLDigger3](https://github.com/DominikBuchner/boldigger3) identifies
sequences against the **BOLD Systems v5** databases. BOLD's online
identification engine only accepts small batches of sequences; BOLDigger3
automates this, adds metadata from a local copy of the BOLD database and
selects the best-fitting hit for each sequence.

**Input:** `.fasta` file with ESV/OTU sequences · **Output:** identification
table (`.xlsx` and `.parquet.snappy`)

- Up to about **10,000 sequences per hour**, depending on the operating mode
- **Resumes** where it stopped if a run is interrupted – just start it again
- A free **BOLD account** is needed once, to download the database
- Needs an **internet connection** during the identification

## 1. Download the BOLD database

Register for a free account at [boldsystems.org](https://www.boldsystems.org).

::::{tab-set}
:::{tab-item} GUI
Page **🔎 BOLDigger3** → **2) Local BOLD database** → enter BOLD user name and
password → **📥 Download latest BOLD database**. The file is saved to
`APSCALE_databases`.
:::
:::{tab-item} Command line
```bash
boldigger3 download_db PATH_TO_OUTPUT_DIR
```

BOLDigger3 asks for your BOLD user name and password and downloads the latest
public data package as a DuckDB file (`.ddb`). If your local copy is already up
to date, nothing is downloaded.
:::
::::

:::{note}
The download is large (several GB) and takes a while. Repeat it from time to
time to get the latest BOLD release.
:::

## 2. Run the identification

::::{tab-set}
:::{tab-item} GUI
Select the **Local BOLD database file**, the **Query FASTA**, the **Operating
mode** and the **BOLD database**, then click **🔎 Start taxonomic assignment
against BOLD**.
:::
:::{tab-item} Command line
```bash
boldigger3 identify PATH_TO_FASTA PATH_TO_DATABASE --db DATABASE_NR --mode OPERATING_MODE
```

`PATH_TO_DATABASE` is the `.ddb` file from step 1.
:::
::::

**Which BOLD library?** (`--db`)

| Nr | Library | Use for |
|----|---------|---------|
| 1 | Animal library (public) | **COI of animals – the usual choice** |
| 2 | Animal species-level library (public + private) | only species-level records, incl. private data |
| 3 | Animal library (public + private) | incl. private data |
| 4 | Validated Canadian arthropod library | Canadian arthropods |
| 5 | Plant library (public) | plants (rbcL, matK, ITS) |
| 6 | Fungi library (public) | fungi (ITS) |
| 7 | Animal secondary markers (public) | animal markers other than COI |
| 8 | Validated animal Red List library | Red List species |

**Which operating mode?** (`--mode`)

| Nr | Mode | Speed | Use for |
|----|------|-------|---------|
| 1 | Rapid species search | fastest | sequences that should match a species closely |
| 2 | Genus and species search | medium | **a good default for metabarcoding data** |
| 3 | Exhaustive search | slowest | many distant sequences, higher-level assignments |

For the COI example data: `--db 1 --mode 2`.

## 3. How the top hit is chosen

BOLDigger3 uses these default thresholds: **species 97 %, genus 95 %, family
90 %, order 85 %, class 75 %, phylum 50 %**.

For each sequence, it looks at the top 100 hits:

1. It finds the highest similarity and the matching threshold (e.g. 100 % → 97 %).
2. It keeps all hits above this threshold and counts how often each taxonomy occurs.
3. It picks the **most common taxonomy without missing data**.
4. If there is none, it moves one taxonomic level up and tries again.

Hits below the species threshold are reported at the matching higher level
(e.g. a 96 % hit only at genus level).

:::{dropdown} 🔧 Advanced: custom thresholds
You can change up to five thresholds (species, genus, family, order, class), in
this order:

```bash
boldigger3 identify PATH_TO_FASTA PATH_TO_DATABASE --db 1 --mode 2 --thresholds 99 97
```

Thresholds you don't give keep their default. In the GUI, use the
**⚖️ Thresholds** box.
:::

## 4. Flags

Flags mark hits that deserve a closer look:

| Flag | Meaning | What to do |
|------|---------|------------|
| 1 · Reverse BIN taxonomy | all supporting hits got their species name only via their BIN | treat the species name with care |
| 2 · Differing taxonomy | the selected taxonomy represents < 90 % of the hits above the threshold | look at the alternatives; consider reporting the genus only |
| 3 · Private data | all supporting hits are private | the references can't be checked publicly |
| 4 · Unique hit | the selected taxonomy is supported by a single hit only | weak support; check the reference record on BOLD |
| 5 · Multiple BINs | the species consists of more than one BIN | possible cryptic species |

:::{tip}
Flags are warnings, not errors. A sensible routine: accept unflagged species,
check species with flags 2, 4 or 5 manually (e.g. on boldsystems.org), and
validate all species with GBIF (TaxonTableTools2 → 🌿 GBIF).
:::

## 5. Outputs

The results are written to a folder `boldigger3_data` next to your FASTA file:

| File | Content |
|------|---------|
| `<fasta name>_identification_result.xlsx` | **one row per sequence**: the selected top hit → TaxonTableTools2 |
| `<fasta name>_identification_result.parquet.snappy` | the same as Parquet |
| `<fasta name>_bold_results_part_*.xlsx` | all hits of all sequences (for checking) |

Key columns of the identification result: `id` (hash), `phylum` … `species`,
`pct_identity` (similarity), `status`, `records`, `records_ratio`,
`selected_level`, `BIN` and `flags`.

In TaxonTableTools2, import this table with the import format **BOLDigger**.

## Updating

```bash
pip install --upgrade boldigger3
```

(or run the APSCALE-installer again).
