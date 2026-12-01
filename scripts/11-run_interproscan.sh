#!/bin/bash
#SBATCH --job-name=InterProScan
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=02:00:00
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err

set -euo pipefail

WORKDIR=/data/users/ekrasniqi/TE_annotation
COURSEDIR=/data/courses/genome_annotation_resources/2026
FINALDIR="$WORKDIR/output/MAKER/final"
PROTEINS="$FINALDIR/assembly.all.maker.proteins.renamed.fasta"
INTERPRO_SIF="$COURSEDIR/containers/InterProScan_5.70.sif"
INTERPRO_DATA="$COURSEDIR/data/interproscan-5.70-102.0/data"

cd "$FINALDIR"

apptainer exec --cleanenv \
    --bind "$WORKDIR" \
    --bind "$COURSEDIR" \
    --bind "$INTERPRO_DATA":/opt/interproscan/data \
    --bind "$FINALDIR/tmp":/temp \
    --pwd "$FINALDIR" "$INTERPRO_SIF" \
    /opt/interproscan/interproscan.sh \
        -appl pfam \
        --disable-precalc \
        -f TSV \
        --goterms \
        --iprlookup \
        --seqtype p \
        -i "$PROTEINS" \
        -o output.iprscan
