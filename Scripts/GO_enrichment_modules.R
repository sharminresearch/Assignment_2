## ============================================================
## Component 2, Task 3 - Functional Specialization Analysis
## GO Biological Process enrichment for MCODE Module 1 and Module 2
## (cervical carcinoma DEG network, GSE9750)
## ============================================================

## ---- Packages ----
# install.packages("BiocManager")
# BiocManager::install(c("clusterProfiler", "org.Hs.eg.db", "enrichplot"))

library(clusterProfiler)
library(org.Hs.eg.db)
library(enrichplot)

## ---- Output directory ----
out_dir <- "Results"
dir.create(out_dir, showWarnings = FALSE)

## ---- Module gene lists (from Module1.2.3_genes.xlsx) ----
module1_genes <- c(
  "ASPM", "CCNB1", "CDC20", "CDK1", "CDKN3", "CENPF", "CEP55", "DLGAP5",
  "FOXM1", "KIF20A", "KIF4A", "MELK", "NEK2", "NUSAP1", "PRC1", "RRM2",
  "TOP2A", "UBE2C", "ZWINT"
)

module2_genes <- c(
  "CDC7", "GINS1", "GMNN", "MCM2", "MCM5", "MCM6", "RFC4"
)

## ---- Helper function: run GO BP enrichment for one module ----
run_go_bp <- function(gene_symbols, module_label) {

  ego <- enrichGO(
    gene          = gene_symbols,
    OrgDb         = org.Hs.eg.db,
    keyType       = "SYMBOL",
    ont           = "BP",
    pAdjustMethod = "BH",
    pvalueCutoff  = 0.05,
    qvalueCutoff  = 0.05,
    readable      = TRUE
  )

  # Simplify to reduce GO term redundancy (remove highly similar terms)
  ego_simplified <- simplify(
    ego,
    cutoff   = 0.7,
    by       = "p.adjust",
    select_fun = min
  )

  # Save full and simplified results as CSV
  write.csv(
    as.data.frame(ego),
    file = file.path(out_dir, paste0("GO_BP_", module_label, "_full.csv")),
    row.names = FALSE
  )
  write.csv(
    as.data.frame(ego_simplified),
    file = file.path(out_dir, paste0("GO_BP_", module_label, ".csv")),
    row.names = FALSE
  )

  # Publication-style dot plot of top 15 enriched terms
  p <- dotplot(ego_simplified, showCategory = 15) +
    ggplot2::ggtitle(paste0("GO Biological Process Enrichment - ", module_label))

  ggplot2::ggsave(
    filename = file.path(out_dir, paste0("GO_BP_", module_label, "_dotplot.pdf")),
    plot = p, width = 8, height = 7
  )

  return(ego_simplified)
}

## ---- Run enrichment for Module 1 (cell-cycle / mitosis module) ----
go_module1 <- run_go_bp(module1_genes, "Module1")

## ---- Run enrichment for Module 2 (DNA replication module) ----
go_module2 <- run_go_bp(module2_genes, "Module2")

## ---- Print top terms to console for quick inspection ----
cat("\n==== Module 1 - Top GO BP terms ====\n")
print(head(as.data.frame(go_module1)[, c("ID", "Description", "GeneRatio", "p.adjust")], 10))

cat("\n==== Module 2 - Top GO BP terms ====\n")
print(head(as.data.frame(go_module2)[, c("ID", "Description", "GeneRatio", "p.adjust")], 10))
