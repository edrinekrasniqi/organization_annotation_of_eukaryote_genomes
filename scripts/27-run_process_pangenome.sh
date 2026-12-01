#!/bin/bash
#SBATCH --job-name=process_pangenome
#SBATCH --output=logs/process_pangenome_%j.out
#SBATCH --error=logs/process_pangenome_%j.err
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:30:00

set -euo pipefail

WORKDIR=/data/users/ekrasniqi/TE_annotation
COURSEDIR=/data/courses/genome_annotation_resources/2026
ANALYSIS_SIF="$COURSEDIR/containers/Annotation_analysis_R4.4.sif"
TMPDIR="$WORKDIR/output/comparisons/Annotation_R_tmp"

mkdir -p "$TMPDIR"
cd "$WORKDIR"

apptainer exec --cleanenv \
    --bind /data --bind "$WORKDIR" \
    --bind "$TMPDIR":/temp --env TMPDIR=/temp --pwd "$WORKDIR" \
    "$ANALYSIS_SIF" Rscript "$WORKDIR/scripts/26-process_pangenome.R"
