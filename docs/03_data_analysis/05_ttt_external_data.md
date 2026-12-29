# TTT: maps, GBIF and ecological indices

These pages connect your data with the outside world: maps, occurrence data
from [GBIF](https://www.gbif.org) and assessment indices.

Most of them need **coordinates** (`Latitude`, `Longitude` in decimal degrees,
e.g. `50.1234`, `6.5678`) in your Metadata Table. Add them in the
**📄 Taxon Table Editor** (see {doc}`01_taxontabletools2`).

## 📍 Biogeography

Sampling Sites & GBIF Validation
: A map of your sampling sites. Optionally, TTT checks for **every species at
  every site** whether GBIF has occurrence records within a chosen radius. This
  can take a while for large datasets.

Taxon Distribution Maps
: Where a selected taxon was detected in your samples.

## 🌿 GBIF

| Tab | What it does |
|-----|--------------|
| Convert GBIF Occurrences | converts a GBIF occurrence download into a table you can compare with your data |
| GBIF Validation | the same validation as in {doc}`APSCALE-blast <../02_taxonomic_assignment/01_apscale_blast>`: replaces synonyms by accepted names (flag F8), optionally adds habitats, and checks occurrences in a region (flags F5–F7). The default region is the centre of your sampling sites |
| GBIF Upload (MDT) | converts your data for the GBIF **Metabarcoding Data Toolkit**, to publish your occurrences on GBIF |

:::{tip}
Run the GBIF validation on every final species list. Species flagged with
**F6 (no occurrence in region)** are not necessarily wrong (new records exist!),
but they need a second look before you report them.
:::

## 🟢 Ecological Status Classes

Assessment indices, e.g. for the EU Water Framework Directive.

European Fish Index (EFI)
: Calculates the EFI from fish data (e.g. 12S). Needs R. If the required
  metadata columns are missing, TTT adds them to your Metadata Table first –
  fill them in and reload the table.

Diathor
: Calculates diatom indices with the R package *diathor* (e.g. rbcL data).
  Needs R and the diathor package; progress is shown in the terminal.

Perlodes
: Converts your macroinvertebrate data into the import format of
  [Perlodes](https://www.gewaesser-bewertung-berechnung.de) (the German
  assessment software for macroinvertebrates). After the assessment, **Import
  Perlodes Results** adds the selected metrics as columns to your Metadata
  Table – ready for **📊 Metadata Comparison**.

## Citing external data

If you use these modules, also cite the programs and data behind them (GBIF
download DOI, EFI, Diathor, …). See {doc}`../05_help/citation`.
