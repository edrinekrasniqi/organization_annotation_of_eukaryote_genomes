#!/bin/bash
#SBATCH --job-name=GFF_iprscan
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err

set -euo pipefail

WORKDIR=/data/users/ekrasniqi/TE_annotation
COURSEDIR=/data/courses/genome_annotation_resources/2026
OUTDIR="$WORKDIR/output/MAKER"
FINALDIR="$OUTDIR/final"
MAKER_SIF="$COURSEDIR/containers/MAKER_3.01.03.sif"

cd "$FINALDIR"

apptainer exec --cleanenv \
    --bind "$OUTDIR/tmp":/tmp \
    --bind "$COURSEDIR" \
    --bind "$WORKDIR" \
    --pwd "$FINALDIR" "$MAKER_SIF" \
    ipr_update_gff \
        assembly.all.maker.noseq.renamed.gff \
        output.iprscan \
    > assembly.all.maker.noseq.renamed.iprscan.gff
