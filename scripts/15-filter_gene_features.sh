#!/bin/bash
#SBATCH --job-name=MAKER_features
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err

set -euo pipefail

WORKDIR=/data/users/ekrasniqi/TE_annotation
FINALDIR="$WORKDIR/output/MAKER/final"

cd "$FINALDIR"

grep -P "\tgene\t|\tCDS\t|\texon\t|\tfive_prime_UTR\t|\tthree_prime_UTR\t|\tmRNA\t" \
    assembly.all.maker.noseq_iprscan_quality_filtered.gff \
    > filtered.genes.renamed.gff3

sed -i '1i##gff-version 3' filtered.genes.renamed.gff3

cut -f3 filtered.genes.renamed.gff3 | sort | uniq
