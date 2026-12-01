library(reshape2)

library(tidyverse)
library(data.table)




data <- "/data/users/ekrasniqi/TE_annotation/output/EDTA/assembly.fasta.mod.EDTA.anno/assembly.fasta.mod.EDTA.RM.nonzero.out.landscape.Div.Rname.tab"

rep_table <- fread(data, header = FALSE, sep = "\t", skip = 2)
rep_table %>% head()


colnames(rep_table) <- c("Rname", "Rclass", "Rfam", 1:50)
rep_table <- rep_table %>% filter(Rfam != "unknown")
rep_table$fam <- paste(rep_table$Rclass, rep_table$Rfam, sep = "/")

table(rep_table$fam)


rep_table.m <- melt(rep_table)



rep_table.m$fam <- factor(rep_table.m$fam, levels = c(
  "LTR/Copia", "LTR/Gypsy",
  "LINE/L1", "SINE/tRNA",
  "DNA/CMC-EnSpm", "DNA/DTA", "DNA/DTC", "DNA/DTH",
  "DNA/DTM", "DNA/DTT", "DNA/hAT-Tip100", "DNA/MULE-MuDR",
  "DNA/PIF-Harbinger", "DNA/Helitron",
  "MITE/DTA", "MITE/DTC", "MITE/DTH", "MITE/DTM", "MITE/DTT",
  "RC/Helitron"
))


rep_table.m$distance <- as.numeric(rep_table.m$variable) / 100 # as it is percent divergence



rep_table.m <- rep_table.m %>% filter(fam != "DNA/Helitron")

ggplot(rep_table.m, aes(fill = fam, x = distance, weight = value / 1000000)) +
  geom_bar() +
  cowplot::theme_cowplot() +
  scale_fill_manual(values = grDevices::hcl.colors(length(levels(rep_table.m$fam)), palette = "Dynamic")) +
  xlab("Distance") +
  ylab("Sequence (Mbp)") +
  theme(axis.text.x = element_text(angle = 90, vjust = 1, size = 9, hjust = 1), plot.title = element_text(hjust = 0.5))

ggsave(filename = "plots/output.pdf", width = 10, height = 5, useDingbats = F)



