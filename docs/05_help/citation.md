# Citing the tools

If you use these tools in your research, please cite them **and** the programs
and databases they rely on.

## Example methods paragraph

> Raw reads were demultiplexed with Demultiplexer2 and processed with APSCALE
> v5.0 (Buchner et al. 2022): paired-end merging, primer trimming and quality
> filtering (maxEE = 1, 195–215 bp) with vsearch (Rognes et al. 2016) and
> cutadapt (Martin 2011), followed by denoising (alpha = 2, minimum size = 4)
> and OTU clustering at 97 % similarity. Taxonomy was assigned with
> APSCALE-blast v3.0 against the MIDORI2 database (Leray et al. 2022) using
> BLAST+ (Camacho et al. 2009). Data were analysed with TaxonTableTools2
> (Macher et al. 2021).

Adapt it to your settings – the APSCALE settings file, the APSCALE-blast run
settings file and the names of your TTT tables document all of them.

## Tools

APSCALE, APSCALE-GUI and APSCALE-Nanopore
: Buchner, D., Macher, T.-H., & Leese, F. (2022). APSCALE: advanced pipeline for
  simple yet comprehensive analyses of DNA metabarcoding data. *Bioinformatics*,
  38(20), 4817–4819. <https://doi.org/10.1093/bioinformatics/btac588>

BOLDigger3
: Buchner, D., & Leese, F. (2020). BOLDigger – a Python package to identify and
  organise sequences with the Barcode of Life Data systems. *Metabarcoding and
  Metagenomics*, 4, e53535. <https://doi.org/10.3897/mbmg.4.53535>

TaxonTableTools2
: Macher, T.-H., Beermann, A. J., & Leese, F. (2021). TaxonTableTools: A
  comprehensive, platform-independent graphical user interface software to
  explore and visualise DNA metabarcoding data. *Molecular Ecology Resources*,
  21, 1705–1714. <https://doi.org/10.1111/1755-0998.13358>

Demultiplexer2
: Please cite the [GitHub repository](https://github.com/DominikBuchner/demultiplexer2).

APSCALE-blast
: Please cite the [GitHub repository](https://github.com/TillMacher/apscale_blast),
  BLAST+ and the database(s) you used.

```{todo}
Add paper references for Demultiplexer2, APSCALE-blast, APSCALE-Nanopore and
TTT2 once published.
```

## Programs used in the background

VSEARCH
: Rognes, T., Flouri, T., Nichols, B., Quince, C., & Mahé, F. (2016). VSEARCH: a
  versatile open source tool for metagenomics. *PeerJ*, 4, e2584.
  <https://doi.org/10.7717/peerj.2584>

Cutadapt
: Martin, M. (2011). Cutadapt removes adapter sequences from high-throughput
  sequencing reads. *EMBnet.journal*, 17(1), 10–12.
  <https://doi.org/10.14806/ej.17.1.200>

Swarm
: Mahé, F., Czech, L., Stamatakis, A., Quince, C., de Vargas, C., Dunthorn, M., &
  Rognes, T. (2022). Swarm v3: towards tera-scale amplicon clustering.
  *Bioinformatics*, 38(1), 267–269. <https://doi.org/10.1093/bioinformatics/btab493>

BLAST+
: Camacho, C., Coulouris, G., Avagyan, V., Ma, N., Papadopoulos, J., Bealer, K., &
  Madden, T. L. (2009). BLAST+: architecture and applications. *BMC
  Bioinformatics*, 10, 421. <https://doi.org/10.1186/1471-2105-10-421>

## Reference databases

Always cite the database you used. Each APSCALE database folder contains a
`citation.txt`.

| Database | Reference |
|----------|-----------|
| MIDORI2 | Leray et al. (2022) *Environmental DNA* 4: 894–907. <https://doi.org/10.1002/edn3.303> |
| UNITE | Abarenkov et al. (2024) *Nucleic Acids Research* 52: D791–D797. <https://doi.org/10.1093/nar/gkad1039> + DOI of the [UNITE release](https://unite.ut.ee/repository.php) |
| SILVA | Quast et al. (2013) *Nucleic Acids Research* 41: D590–D596. <https://doi.org/10.1093/nar/gks1219> |
| PR2 | Guillou et al. (2013) *Nucleic Acids Research* 41: D597–D604. <https://doi.org/10.1093/nar/gks1160> |
| Diat.barcode | Rimet et al. (2019) *Scientific Reports* 9: 15116. <https://doi.org/10.1038/s41598-019-51500-6> |
| ITS2 vascular plants | Quaresma et al. (2024) *Scientific Data* 11: 129. <https://doi.org/10.1038/s41597-024-02962-5> |
| trnL (CRUX / Anacapa) | Curd et al. (2019) *Methods in Ecology and Evolution* 10: 1469–1475. <https://doi.org/10.1111/2041-210X.13214> |
| BOLD | Ratnasingham et al. (2024) BOLD v4, in *DNA Barcoding: Methods and Protocols*, pp. 403–441, + DOI of the [BOLD data package](https://boldsystems.org/about/citation/) |

## TaxonTableTools2 modules

If you use these modules, also cite:

| Module | Reference |
|--------|-----------|
| MAFFT | Katoh & Standley (2013) *Molecular Biology and Evolution* 30: 772–780. <https://doi.org/10.1093/molbev/mst010> |
| IQ-TREE | Wong et al. (2025) IQ-TREE 3, *EcoEvoRxiv*. <https://doi.org/10.32942/X2P62N>; Minh et al. (2020) *Molecular Biology and Evolution* 37: 1530–1534. <https://doi.org/10.1093/molbev/msaa015> |
| PICRUSt2 | Douglas et al. (2020) *Nature Biotechnology* 38: 685–688. <https://doi.org/10.1038/s41587-020-0548-6> |
| GBIF | the DOI of your GBIF occurrence download, or GBIF.org (year) GBIF Home Page, <https://www.gbif.org> |
| EFI | Pont et al. (2006) *Journal of Applied Ecology* 43: 70–80. <https://doi.org/10.1111/j.1365-2664.2005.01126.x> |
| Diathor | Nicolosi Gelis et al. (2022) *Ecological Modelling* 465: 109859. <https://doi.org/10.1016/j.ecolmodel.2021.109859> |
