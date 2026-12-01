#!/bin/bash
#SBATCH --job-name=filter_FASTA
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err

set -euo pipefail

WORKDIR=/data/users/ekrasniqi/TE_annotation
COURSEDIR=/data/courses/genome_annotation_resources/2026
FINALDIR="$WORKDIR/output/MAKER/final"
ANALYSIS_SIF="$COURSEDIR/containers/Annotation_analysis_R4.4.sif"

cd "$FINALDIR"

apptainer exec --cleanenv \
    --bind "$COURSEDIR" \
    --bind "$WORKDIR" \
    --pwd "$FINALDIR" "$ANALYSIS_SIF" \
    seqkit grep -f list.txt \
    assembly.all.maker.transcripts.renamed.fasta \
    -o assembly.all.maker.transcripts.renamed.filtered.fasta

apptainer exec --cleanenv \
    --bind "$COURSEDIR" \
    --bind "$WORKDIR" \
    --pwd "$FINALDIR" "$ANALYSIS_SIF" \
    seqkit grep -f list.txt \
    assembly.all.maker.proteins.renamed.fasta \
    -o assembly.all.maker.proteins.renamed.filtered.fasta
