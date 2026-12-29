# Optional programs for TaxonTableTools2

A few TTT modules use external programs. You only need them for these modules,
and TTT tells you when something is missing. Install them into the activated
environment (`conda activate metabarcoding101`):

| Program | Needed for | Installation |
|---------|------------|--------------|
| [MAFFT](https://mafft.cbrc.jp/alignment/software/) | Alignments for phylogenetic trees and haplotype networks | `conda install -c bioconda mafft` |
| [IQ-TREE](https://iqtree.github.io/) | Maximum-likelihood trees | `conda install -c bioconda iqtree` |
| [R](https://www.r-project.org/) | European Fish Index (EFI), Diathor | `conda install -c conda-forge r-base` |
| [PICRUSt2](https://github.com/picrust/picrust2) | Predicted functions of bacteria (16S) | separate environment, see below |

:::{dropdown} 🔧 Advanced: installing PICRUSt2
PICRUSt2 needs older package versions and is therefore installed in its own
environment called `picrust2`. TTT runs it there automatically.

```bash
conda create -n picrust2 -c conda-forge -c bioconda "picrust2>=2.6.4"
```

On Apple silicon Macs (M1–M4), some dependencies only exist for Intel Macs, so
install the Intel versions (they run via Rosetta):

```bash
CONDA_SUBDIR=osx-64 conda create -n picrust2 -c conda-forge -c bioconda "picrust2>=2.6.4"
conda activate picrust2
conda config --env --set subdir osx-64
```
:::

## Next step

{doc}`04_example_data`
