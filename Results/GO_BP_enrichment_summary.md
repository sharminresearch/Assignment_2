# GO Biological Process Enrichment Summary (Component 2, Task 3)

GO BP enrichment was performed with `clusterProfiler::enrichGO` (org.Hs.eg.db, BH-adjusted
p/q < 0.05) for the MCODE Module 1 (19 genes) and Module 2 (7 genes) gene sets, followed by
`simplify()` (cutoff = 0.7) to remove redundant terms. Full results: `GO_BP_Module1.csv`,
`GO_BP_Module2.csv`.

## Module 1 (cell-cycle / mitosis module)

Visualizations: `Figures/Module1_GO_Barplot.pdf`, `Figures/Module1_GO_Dotplot.pdf`.

Top enriched terms (by adjusted p-value) include **nuclear chromosome segregation**
(13/19 genes, p.adj = 9.2e-17), **sister chromatid segregation**, **mitotic sister chromatid
segregation**, **chromosome segregation**, **nuclear division**, **mitotic nuclear division**,
**mitotic cell cycle phase transition**, **spindle organization**, **cytokinesis**,
**G2/M transition of mitotic cell cycle**, and **kinetochore assembly**.

**Dominant biological process:** Module 1 is overwhelmingly enriched for **mitotic chromosome
segregation and cell division machinery** - i.e., the spindle assembly/kinetochore apparatus,
sister-chromatid separation, and mitotic phase-transition control. This is consistent with the
module's biological annotation as a cell-cycle/mitotic progression cluster and reflects the
proliferative phenotype of cervical carcinoma.

## Module 2 (DNA replication module)

Visualizations: `Figures/Module2_GO_Barplot.pdf`, `Figures/Module2_GO_Dotplot.pdf`.

Top enriched terms include **regulation of DNA-templated DNA replication** (6/7 genes,
p.adj = 1.2e-13), **DNA-templated DNA replication** (7/7 genes), **DNA replication** (7/7 genes),
**regulation of DNA replication**, **nuclear DNA replication**, **cell cycle DNA replication**,
**double-strand break repair via break-induced replication**, **regulation of DNA-templated DNA
replication initiation**, **DNA duplex unwinding**, and **recombinational repair**.

**Dominant biological process:** Module 2 is dominated by **DNA replication initiation and
licensing** (pre-replication complex assembly/activation - MCM2/5/6, GINS1, CDC7, GMNN, RFC4),
with a secondary signal for **replication-associated DNA repair** (homologous recombination /
break-induced replication, double-strand break repair). This is consistent with the module's
annotation as a DNA replication licensing / pre-replication complex cluster.

## Cross-module comparison

The two modules represent largely non-overlapping but complementary aspects of the cell
division cycle: Module 1 captures the **execution of mitosis** (chromosome segregation,
spindle/kinetochore function, cytokinesis), while Module 2 captures the **initiation of DNA
replication** (S-phase licensing) together with the genome-maintenance pathways that protect
replication forks. Together they indicate that the cervical carcinoma DEG network is dominated
by genes driving unchecked proliferation through both replication initiation and mitotic
progression.
