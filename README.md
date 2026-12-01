# Genome annotation of *Arabidopsis thaliana* accession Est-0

**Author:** [Edrine Krasniqi]
**Course:** [Organization and Annotation of Euakryote Genomes], [The University of Bern]
**Year:** 2026

This is the pipeline used during the course practicals for annotating transposable elements (TEs) and genes in a genome assembly,
followed by orthology and synteny comparisons with other accessions and TAIR10.
Scripts were run on the IBU cluster with Slurm and Apptainer containers.

## Repository contents

- `scripts/` – all analysis scripts, numbered in the order they were run
- `visualized_results/` – selected figures

## Pipeline

### 1. TE annotation (scripts 01–04)
| Script | Purpose |
|---|---|
| 01-run_EDTA.sh | De novo TE annotation with EDTA |
| 02-run_TEsorter_full_length_LTRs.sh | Classify full-length LTR retrotransposons into clades |
| 03-annotation_circlize.R | Plot TE superfamily density across the genome |
| 04-plot_div.R | TE landscape plot (sequence divergence per superfamily) |

### 2. Gene annotation (scripts 05–23)
| Script | Purpose |
|---|---|
| 05-run_maker.sh | Gene prediction with MAKER |
| 06-merge_maker.sh | Merge MAKER output into single GFF/FASTA files |
| 07–10 | Assign consistent gene IDs and rename GFF, proteins and transcripts |
| 11-run_interproscan.sh | Functional annotation with InterProScan |
| 12-update_gff_iprscan.sh | Add InterProScan results to the GFF |
| 13-calculate_AED.sh | Annotation Edit Distance (AED) distribution |
| 14-quality_filter.sh | Filter gene models by AED and Pfam domains |
| 15-filter_gene_features.sh | Keep only gene features in the GFF |
| 16-filter_fasta.sh | Extract sequences of retained genes |
| 17–19 | Sequence and length checks |
| 20-longest_isoforms.sh | Keep the longest isoform per gene |
| 21-run_BUSCO.sh | Annotation completeness with BUSCO |
| 22-run_AGAT.sh | Annotation statistics with AGAT |
| 23-gene_TE_density.R | Compare gene and TE density along scaffolds |

### 3. Orthology and synteny (scripts 24–29)
| Script | Purpose |
|---|---|
| 24-genespace.R / 25-run_genespace.sh | Synteny and orthology analysis with GENESPACE |
| 26-process_pangenome.R / 27-run_process_pangenome.sh | Core/accessory genes and copy-number variation |
| 28-riparian_plots.R / 29-run_riparian_plots.sh | Riparian synteny plots |

## Tools
EDTA, TEsorter, MAKER, InterProScan, BUSCO, AGAT, GENESPACE, R (circlize, tidyverse)