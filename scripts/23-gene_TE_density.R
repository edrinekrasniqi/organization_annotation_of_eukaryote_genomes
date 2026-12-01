library(circlize)
library(tidyverse)
library(ComplexHeatmap)


setwd("/data/users/ekrasniqi/TE_annotation/output/circlize")


te_file <- "assembly.fasta.mod.EDTA.TEanno.gff3"
gene_file <- "../MAKER/final/filtered.genes.renamed.gff3"
fai_file <- "assembly.fasta.fai"


te_data <- read.table(
    te_file, header = FALSE, sep = "\t",
    stringsAsFactors = FALSE, comment.char = "#", fill = TRUE
)


gene_data <- read.table(
    gene_file, header = FALSE, sep = "\t",
    stringsAsFactors = FALSE, comment.char = "#", fill = TRUE
)


gene_data <- gene_data[gene_data$V3 == "gene", ]


custom_ideogram <- read.table(
    fai_file, header = FALSE, stringsAsFactors = FALSE
)

custom_ideogram$chr <- custom_ideogram$V1
custom_ideogram$start <- 0
custom_ideogram$end <- custom_ideogram$V2
custom_ideogram <- custom_ideogram[, c("chr", "start", "end")]


custom_ideogram <- custom_ideogram[
    order(custom_ideogram$end, decreasing = TRUE), 
]
custom_ideogram <- custom_ideogram[1:20, ]


filter_superfamily <- function(gff_data, superfamily, custom_ideogram) {
    gff_data[gff_data$V3 == superfamily, ] %>%
        mutate(
            chrom = V1,
            start = V4,
            end = V5,
            strand = V7
        ) %>%
        select(chrom, start, end, strand) %>%
        filter(chrom %in% custom_ideogram$chr)
}


gene_density_data <- gene_data %>%
    mutate(
        chrom = V1,
        start = V4,
        end = V5,
        strand = V7
    ) %>%
    select(chrom, start, end, strand) %>%
    filter(chrom %in% custom_ideogram$chr)


pdf("05-gene_TE_density.pdf", width = 12, height = 12)

gaps <- c(rep(1, length(custom_ideogram$chr) - 1), 5)

circos.par(
    start.degree = 90,
    gap.after = 1,
    track.margin = c(0, 0),
    gap.degree = gaps
)


circos.genomicInitialize(custom_ideogram)


circos.genomicDensity(
    gene_density_data,
    count_by = "number",
    col = "black",
    track.height = 0.08,
    window.size = 1e5
)


circos.genomicDensity(
    filter_superfamily(te_data, "Gypsy_LTR_retrotransposon", custom_ideogram),
    count_by = "number",
    col = "darkgreen",
    track.height = 0.07,
    window.size = 1e5
)

circos.genomicDensity(
    filter_superfamily(te_data, "Copia_LTR_retrotransposon", custom_ideogram),
    count_by = "number",
    col = "darkred",
    track.height = 0.07,
    window.size = 1e5
)

circos.genomicDensity(
    filter_superfamily(te_data, "helitron", custom_ideogram),
    count_by = "number",
    col = "orange",
    track.height = 0.07,
    window.size = 1e5
)

circos.genomicDensity(
    filter_superfamily(te_data, "Mutator_TIR_transposon", custom_ideogram),
    count_by = "number",
    col = "blue",
    track.height = 0.07,
    window.size = 1e5
)

circos.genomicDensity(
    filter_superfamily(te_data, "CACTA_TIR_transposon", custom_ideogram),
    count_by = "number",
    col = "purple",
    track.height = 0.07,
    window.size = 1e5
)


circos.clear()
dev.off()
