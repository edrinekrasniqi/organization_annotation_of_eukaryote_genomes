#!/bin/bash
#SBATCH --job-name=longest_isoforms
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
    seqkit fx2tab -n -i -l \
    assembly.all.maker.proteins.renamed.filtered.fasta |
awk '{
    id=$1
    seqlen=$2
    gene=id
    sub(/-R.*/, "", gene)

    if (!(gene in max_length) || seqlen > max_length[gene]) {
        max_length[gene]=seqlen
        best[gene]=id
    }
}
END {
    for (gene in best) print best[gene]
}' > protein_longest_ids.txt


apptainer exec --cleanenv \
    --bind "$COURSEDIR" \
    --bind "$WORKDIR" \
    --pwd "$FINALDIR" "$ANALYSIS_SIF" \
    seqkit grep -f protein_longest_ids.txt \
    assembly.all.maker.proteins.renamed.filtered.fasta \
    -o assembly.all.maker.proteins.renamed.longest.fasta


apptainer exec --cleanenv \
    --bind "$COURSEDIR" \
    --bind "$WORKDIR" \
    --pwd "$FINALDIR" "$ANALYSIS_SIF" \
    seqkit fx2tab -n -i -l \
    assembly.all.maker.transcripts.renamed.filtered.fasta |
awk '{
    id=$1
    seqlen=$2
    gene=id
    sub(/-R.*/, "", gene)

    if (!(gene in max_length) || seqlen > max_length[gene]) {
        max_length[gene]=seqlen
        best[gene]=id
    }
}
END {
    for (gene in best) print best[gene]
}' > transcript_longest_ids.txt


apptainer exec --cleanenv \
    --bind "$COURSEDIR" \
    --bind "$WORKDIR" \
    --pwd "$FINALDIR" "$ANALYSIS_SIF" \
    seqkit grep -f transcript_longest_ids.txt \
    assembly.all.maker.transcripts.renamed.filtered.fasta \
    -o assembly.all.maker.transcripts.renamed.longest.fasta