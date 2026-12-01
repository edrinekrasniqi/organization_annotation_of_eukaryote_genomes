#!/bin/bash
#SBATCH --job-name=riparian
#SBATCH --output=logs/riparian_%j.out
#SBATCH --error=logs/riparian_%j.err
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=01:00:00

WORKDIR="/data/users/ekrasniqi/TE_annotation"
COURSEDIR="/data/courses/genome_annotation_resources/2026"
GENESPACE_SIF="$COURSEDIR/containers/genespace_latest.sif"
TMPDIR="$WORKDIR/output/comparisons/GENESPACE_R_tmp"

mkdir -p "$TMPDIR"

apptainer exec --cleanenv \
    --bind /data \
    --bind "$WORKDIR" \
    --bind "$TMPDIR":/temp \
    --env TMPDIR=/temp \
    --pwd "$WORKDIR" \
    "$GENESPACE_SIF" \
    Rscript "$WORKDIR/scripts/28-riparian_plots.R"
