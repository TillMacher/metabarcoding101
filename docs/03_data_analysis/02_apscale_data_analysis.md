# APSCALE analyze module

APSCALE includes an **analyze module**: a browser-based interface that works
directly on the **read data store** of your project
(`11_read_table/data/NAME_read_data_storage.duckdb`). It handles even very large
datasets quickly, because it never loads the whole table into memory.

**Input:** a finished APSCALE project · **Output:** files in `12_analyze/data`

## Start the analyze module

::::{tab-set}
:::{tab-item} GUI
APSCALE-GUI → page **📊 Data Analysis** → **Open APSCALE analysis window**.
:::
:::{tab-item} Command line
```bash
conda activate metabarcoding101
apscale --analyze PATH/TO/NAME_apscale
```

(or run `apscale --analyze` inside the project folder)
:::
::::

The interface opens in a new browser tab.

## Modules

| Page | What you do there |
|------|-------------------|
| 1 · Add sample metadata | add information per sample, e.g. site, date, habitat, coordinates |
| 2 · Add sequence metadata | add information per sequence, e.g. the taxonomy from APSCALE-blast or BOLDigger3 |
| 3 · Search GBIF species names | harmonise species names with the GBIF backbone taxonomy |
| 4 · Perform GBIF validation | check species names via GBIF occurrence records |
| 5 · Prepare ENA upload | prepare your raw data and metadata for submission to the European Nucleotide Archive |
| 6 · Export read tables | filter by sample or sequence metadata and export read tables, optionally split by a metadata column (e.g. one table per site) |

A typical use:

1. Add the taxonomy table as **sequence metadata** and your sample sheet as
   **sample metadata**.
2. **Export read tables**, e.g. only fish, only spring samples, or one table
   per site.
3. Use the exported tables (Excel or Parquet) in your own analyses, e.g. in
   R or Python. They include the GBIF taxonomy and validation columns if you
   ran these steps.

```{todo}
Add a short walkthrough for each module with the example dataset (inputs,
settings, outputs), and screenshots.
```
