# ==========================================================
# TASK 3: GO Biological Process Enrichment Analysis
# Module 1 & Module 2 using clusterProfiler
# ==========================================================

# Install packages (run once)
if (!requireNamespace("BiocManager", quietly = TRUE))
  install.packages("BiocManager")

BiocManager::install("clusterProfiler")
BiocManager::install("org.Hs.eg.db")
BiocManager::install("enrichplot")

# Load libraries
library(clusterProfiler)
library(org.Hs.eg.db)
library(enrichplot)
library(ggplot2)
library(readxl)

# ==========================================================
# STEP 1: Load Excel File
# ==========================================================

# Set your file path
file_path <- "Module1.2.3 genes.xlsx"

# Read excel
gene_data <- read_excel(file_path)

# ==========================================================
# STEP 2: Extract Module 1 & Module 2 Genes
# ==========================================================

module1_genes <- na.omit(gene_data$Module1_genes)
module2_genes <- na.omit(gene_data$Module2_genes)

print(module1_genes)
print(module2_genes)

# ==========================================================
# STEP 3: Convert Gene Symbols to Entrez IDs
# ==========================================================

module1_entrez <- bitr(
  module1_genes,
  fromType = "SYMBOL",
  toType = "ENTREZID",
  OrgDb = org.Hs.eg.db
)

module2_entrez <- bitr(
  module2_genes,
  fromType = "SYMBOL",
  toType = "ENTREZID",
  OrgDb = org.Hs.eg.db
)

# ==========================================================
# STEP 4: GO Biological Process Enrichment
# ==========================================================

go_module1 <- enrichGO(
  gene = module1_entrez$ENTREZID,
  OrgDb = org.Hs.eg.db,
  ont = "BP",
  pAdjustMethod = "BH",
  pvalueCutoff = 0.05,
  qvalueCutoff = 0.05,
  readable = TRUE
)

go_module2 <- enrichGO(
  gene = module2_entrez$ENTREZID,
  OrgDb = org.Hs.eg.db,
  ont = "BP",
  pAdjustMethod = "BH",
  pvalueCutoff = 0.05,
  qvalueCutoff = 0.05,
  readable = TRUE
)

# ==========================================================
# STEP 5: Save Results as CSV
# ==========================================================

write.csv(
  as.data.frame(go_module1),
  "GO_BP_Module1.csv",
  row.names = FALSE
)

write.csv(
  as.data.frame(go_module2),
  "GO_BP_Module2.csv",
  row.names = FALSE
)

# ==========================================================
# STEP 6: Generate Publication-Quality Plots
# ==========================================================

# Module 1 Dotplot
pdf("Module1_GO_Dotplot.pdf", width = 10, height = 8)

dotplot(go_module1,
        showCategory = 15,
        title = "GO Biological Process Enrichment - Module 1")

dev.off()

# Module 2 Dotplot
pdf("Module2_GO_Dotplot.pdf", width = 10, height = 8)

dotplot(go_module2,
        showCategory = 15,
        title = "GO Biological Process Enrichment - Module 2")

dev.off()

# Optional Barplots

pdf("Module1_GO_Barplot.pdf", width = 10, height = 8)

barplot(go_module1,
        showCategory = 15,
        title = "GO BP Enrichment - Module 1")

dev.off()

pdf("Module2_GO_Barplot.pdf", width = 10, height = 8)

barplot(go_module2,
        showCategory = 15,
        title = "GO BP Enrichment - Module 2")

dev.off()

# ==========================================================
# STEP 7: View Top Enrichment Results
# ==========================================================

head(as.data.frame(go_module1))

head(as.data.frame(go_module2))

# ==========================================================
# DONE
# Files Generated:
# 1. GO_BP_Module1.csv
# 2. GO_BP_Module2.csv
# 3. Module1_GO_Dotplot.pdf
# 4. Module2_GO_Dotplot.pdf
# 5. Module1_GO_Barplot.pdf
# 6. Module2_GO_Barplot.pdf
# ==========================================================