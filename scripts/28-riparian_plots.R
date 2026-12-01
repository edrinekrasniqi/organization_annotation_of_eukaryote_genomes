library(GENESPACE)

wd <- "/data/users/ekrasniqi/TE_annotation/output/comparisons/GENESPACE"
focal_genome <- "Est_0"

load(file.path(wd, "results", "gsParams.rda"))

dir.create(file.path(wd, "processed_riparian"), showWarnings = FALSE)


plot_riparian(
    gsParam,
    genomeIDs = c("TAIR10", focal_genome),
    refGenome = "TAIR10",
    reorderBySynteny = TRUE,
    pdfFile = file.path(wd, "processed_riparian", "Est_0_vs_TAIR10.pdf")
)


flips <- data.frame(  genome = focal_genome,
    chr = c(
        "contig_61",
        "contig_66",
        "contig_79",
        "contig_81",
        "contig_82",
        "contig_84",
        "contig_87",
        "contig_118",
        "contig_123",
        "contig_127",
        "contig_132",
        "contig_135"
    ))

plot_riparian(
    gsParam,
    genomeIDs = c("TAIR10", focal_genome),
    refGenome = "TAIR10",
    reorderBySynteny = TRUE,
    syntenyWeight = 1,
    invertTheseChrs = flips,
    pdfFile = file.path(wd, "processed_riparian", "Est_0_vs_TAIR10_oriented.pdf")
)


plot_riparian(
    gsParam,
    refGenome = "TAIR10",
    reorderBySynteny = TRUE,
    syntenyWeight = 1,
    invertTheseChrs = flips,
    scalePlotWidth = 1.5,
    pdfFile = file.path(wd, "processed_riparian", "all_genomes_TAIR10.pdf")
)
