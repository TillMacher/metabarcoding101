# TTT: analyses and plots

Once your table is clean, the **Analyses** pages turn it into figures. All
plots are interactive in the browser (zoom, hover, hide groups by clicking the
legend) and saved automatically as `.pdf` and `.html`, together with the data
behind each plot.

## Options you will see everywhere

Select Taxonomic Level
: The level the analysis is done on, e.g. *Species*, *Genus*, *Family* – or
  the ESVs/OTUs themselves. ESVs with identical taxonomy are combined at the
  chosen level.

Select Sample Level / Group Level
: *Samples* (each sample on its own) or **any column of your Metadata Table**
  (e.g. *Site*, *Season*): samples are then grouped by this column. This is why
  good metadata pays off.

Handle Missing Taxonomy
: **Exclude** ESVs without a name at the chosen level (e.g. no species
  assignment), or **Include** them as "unassigned".

Color Mode
: colour sequence, colour scale or a single colour (defined in **⚙️ Settings**).

:::{tip}
Work at **species level** for species lists and richness. Use **higher levels**
(family, order) for read proportions and when many ESVs are not assigned to
species. Use **ESVs** for haplotype analyses.
:::

## 📈 Read Proportions

| Tab | What it shows | Good for |
|-----|---------------|----------|
| Read Distribution | stacked bars of the reads (relative or absolute) or ESV counts per taxon and sample; rare taxa can be lumped into "Other" | which groups dominate each sample |
| Rarefaction | how many taxa you would have found with fewer reads (or samples) | **was the sequencing deep enough?** If the curves flatten out, yes |
| Auto-correlation | the relation between reads and ESVs | spotting samples with unusual read/ESV ratios |

:::{note}
Read numbers in metabarcoding are **not** a reliable measure of abundance or
biomass. They depend on primer bias, DNA quality and copy numbers. Use them to
compare the same taxon between samples, not different taxa within a sample.
:::

## 🌱 Alpha Diversity

Diversity **within** each sample (or group).

| Measure | Meaning |
|---------|---------|
| Richness | number of taxa – the most robust measure for metabarcoding |
| Shannon Diversity | richness and evenness combined (uses read numbers) |
| Pielou / Heip Evenness | how evenly the reads are distributed among taxa (0 = one taxon dominates, 1 = all equal) |

Display as bar, scatter, box or violin plot. With a metadata column as sample
level, you get one box per group (e.g. per site) – a quick way to compare
groups.

**Circle Diagram:** a nested view of your taxonomy (e.g. phyla → classes),
coloured by richness and relative reads.

## 🌎 Beta Diversity

Differences in community composition **between** samples.

| Distance | Uses | Recommended for |
|----------|------|-----------------|
| **Jaccard** (qualitative) | presence/absence | **most metabarcoding studies** |
| **Bray-Curtis** (quantitative) | read numbers | if you trust relative read numbers (normalise first) |

| Tab | What it shows |
|-----|---------------|
| Beta Diversity Matrix | (dis)similarity of every pair of samples as a heatmap |
| PCoA | ordination: samples that are close have similar communities. Step 1 calculate, step 2 choose axes and plot (2D or 3D) |
| NMDS | alternative ordination (2 or 3 dimensions); the stress value is shown in the plot title (< 0.2 is acceptable) |
| Nestedness & Turnover | splits the Jaccard distance into **turnover** (taxa are replaced) and **nestedness** (taxa are lost/gained); compare to the starting point, to adjacent samples or all pairs |
| RDA | how much of the community composition is explained by numeric metadata (e.g. temperature, pH, distance to source) |

:::{tip}
In PCoA and NMDS, set **Group Level** to a metadata column and **Grouping
Display** to *Outlines* to see whether groups (e.g. sites, seasons) separate.
:::

## 🧪 Sample Comparison

Venn Diagram
: shared and unique taxa between 2 or 3 samples or groups.

UpSet Chart
: the same for any number of groups: each bar is the number of taxa found in
  exactly the groups marked with dots below.

## 🔍 Population Dynamics

Uses the **ESVs** (different sequences of the same species = haplotypes).
Load an ESV table that is **not** simplified.

| Tab | What it shows | Needs |
|-----|---------------|-------|
| Haplotype Distribution | which haplotypes of a species occur in which samples (max. 300 ESVs) | – |
| Phylogenetic Tree | Neighbor-Joining tree, or Maximum-Likelihood tree with model selection and bootstraps | MAFFT; IQ-TREE for ML |
| Haplotype Network | minimum spanning network: haplotypes connected by the fewest mutations | MAFFT |

## 📆 Time Series

Needs a **Date** (or other time) column in the Metadata Table.

Richness Over Time
: richness per time point (e.g. per month), optionally one line per group
  (e.g. per site) and with trend lines, or the relative reads of selected taxa
  over time.

Animated Timeline
: an animation of your data over time, exported as `.mp4` or `.gif` – nice for
  presentations.

## 📊 Metadata Comparison

Compares columns of the Metadata Table with each other: box, violin, scatter or
bar plot (with Spearman correlation), or three columns as 3D scatter plot. Use
it, e.g., to plot richness or index values against environmental variables.

## Next step

{doc}`05_ttt_external_data`
