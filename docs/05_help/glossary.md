# Glossary

Alpha diversity
: Diversity within one sample, e.g. the number of taxa (richness).

Amplicon
: The DNA fragment amplified by PCR with a specific primer pair.

Beta diversity
: Differences in community composition between samples (e.g. Jaccard, Bray-Curtis).

BIN
: Barcode Index Number – a cluster of COI sequences on BOLD that roughly corresponds to a species.

BLAST
: Basic Local Alignment Search Tool – finds the most similar sequences in a reference database.

Chimera
: An artificial sequence formed from two different templates during PCR. Removed during denoising.

Conda environment
: An isolated installation of a program and all its dependencies (here: `metabarcoding101`).

Demultiplexing
: Sorting pooled reads back into their original samples using tags/indices.

Denoising
: Removing sequencing errors to obtain exact sequence variants (ESVs).

Dereplication
: Collapsing identical sequences into one, keeping track of how often each occurred.

eDNA
: Environmental DNA – DNA that organisms leave in their environment (water, soil, air).

ESV
: Exact sequence variant – a unique, denoised sequence. Also called ASV (amplicon sequence variant).

E-value
: The number of hits of similar quality expected by chance in a BLAST search. Lower is better.

Expected errors (maxEE)
: The number of wrong bases expected in a read, calculated from its quality scores.

FASTA / FASTQ
: Text formats for sequences. FASTQ also contains a quality score for every base.

Flag
: A warning attached to a taxonomic assignment that needs a closer look (APSCALE-blast `F1`–`F8`, BOLDigger3 `1`–`5`).

GBIF
: Global Biodiversity Information Facility – a database of species occurrence records.

Hash
: The unique ID of a sequence (SHA3-256). The same sequence has the same hash in every APSCALE project.

Inline tag
: A short sequence added in front of the primer to label which sample a read belongs to.

Marker
: The DNA region that is amplified and sequenced (e.g. COI, 12S, 18S).

Metadata table
: The second sheet of a Taxon table with information per sample (site, date, coordinates, …).

Negative control (NC)
: A sample without template DNA, used to detect contamination.

Normalisation (rarefying)
: Randomly sub-sampling all samples to the same number of reads.

OTU
: Operational taxonomic unit – a group of similar sequences (e.g. 97 % similarity). In APSCALE also called *sequence group*.

Paired-end merging
: Combining the forward (R1) and reverse (R2) read of a fragment into one sequence.

Parquet
: A fast, compressed table format for large datasets (`.parquet.snappy`).

PCoA / NMDS
: Ordination methods that show the similarity of samples in a 2D or 3D plot.

Primer trimming
: Removing the primer sequences (and anything in front of them) from the reads.

Project report
: Excel file of an APSCALE project with the number of reads before and after every step.

Quality filtering
: Removing reads with too many expected errors or an unexpected length.

Rarefaction curve
: Shows how the number of taxa increases with the number of reads; flattening curves mean sufficient sequencing depth.

Read
: One sequence produced by the sequencer.

Read table
: ESVs/OTUs × samples with read counts (output of APSCALE).

Reference database
: A collection of sequences with known taxonomy used for taxonomic assignment (e.g. BOLD, MIDORI2, SILVA).

Replicate
: A repeated PCR or extraction of the same sample, used to check reliability.

Richness
: The number of taxa in a sample.

Similarity threshold
: The minimum similarity to a reference needed to assign a name at a taxonomic level (e.g. 98 % for species).

Swarm clustering
: A clustering method that groups sequences iteratively by small differences, without a fixed threshold.

Taxon table
: Read table + taxonomy + metadata in one file (the main input for TTT).

Taxonomy table
: The taxonomic assignment of each ESV/OTU (output of APSCALE-blast or BOLDigger3).
