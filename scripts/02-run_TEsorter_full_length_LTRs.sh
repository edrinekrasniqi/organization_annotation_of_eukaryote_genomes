#!/bin/bash
#SBATCH --job-name=TEsorter_intact_LTR
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --account=class-sbl-30004-ws-2026
#SBATCH --reservation=class-sbl-30004-2026-10-15
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err
set -euo pipefail
COURSEDIR=/data/courses/genome_annotation_resources/2026
WORKDIR=/data/users/ekrasniqi/TE_annotation  


RAW="$WORKDIR/output/EDTA"

shopt -s nullglob
FASTA=("$RAW"/*.mod.EDTA.raw/*.mod.LTR.intact.raw.fa)
GFF=("$RAW"/*.mod.EDTA.raw/*.mod.LTR.intact.raw.gff3)

OUTDIR="$WORKDIR/output/LTR_full_length"
unset SINGULARITY_BIND APPTAINER_BIND SINGULARITY_TMPDIR
mkdir -p "$OUTDIR/tmp"

cp "${FASTA[0]}" "$OUTDIR/intact_LTR.fa"
cp "${GFF[0]}" "$OUTDIR/intact_LTR.gff3"
cd "$OUTDIR"
apptainer exec -C --bind "$WORKDIR" --bind "$COURSEDIR" \
    --bind "$OUTDIR/tmp":/tmp --pwd "$OUTDIR" \
    "$COURSEDIR/containers/TEsorter_1.3.0.sif" \
    TEsorter intact_LTR.fa -db rexdb-plant -p "$SLURM_CPUS_PER_TASK"