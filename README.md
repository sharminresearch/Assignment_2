# Assignment 2 — From Differential Expression to Therapeutic Target Discovery

**R for Bioinformatics & Transcriptomic Data Analysis**
Department of Biomedical Engineering, Military Institute of Science and Technology

> A pharmaceutical company is developing a first-in-class targeted therapy for cervical
> carcinoma. This project moves beyond a simple differential expression (DE) gene list to
> identify the most influential molecular regulators in the disease-associated
> protein–protein interaction (PPI) landscape, and prioritizes a robust panel of candidate
> therapeutic targets by integrating **protein interaction topology**, **network module
> detection**, and **centrality-based prioritization**.

---

## Table of contents

- [Project overview](#project-overview)
- [Repository structure](#repository-structure)
- [Workflow summary](#workflow-summary)
  - [Component 1 — STRING PPI network reconstruction](#component-1--string-ppi-network-reconstruction)
  - [Component 2 — Network topology mining & target prioritization](#component-2--network-topology-mining--target-prioritization)
  - [Component 3 — Written report](#component-3--written-report)
- [Key results at a glance](#key-results-at-a-glance)
- [How to reproduce](#how-to-reproduce)
- [Progress checklist](#progress-checklist)

---

## Project overview

| | |
|---|---|
| **Disease context** | Cervical carcinoma (GEO series GSE9750) |
| **Input data** | `Datasets/deg_results_GSE9750.csv` — DEGs filtered at \|logFC\| > 1.5 and adj.P.Val < 0.05 |
| **Network source** | [STRING](https://string-db.org) protein–protein interaction database (all evidence channels active, high confidence) |
| **Network analysis** | Cytoscape (force-directed layout, MCODE module detection, cytoHubba centrality ranking) |
| **Functional annotation** | GO Biological Process enrichment via `clusterProfiler` (R/Bioconductor) |
| **Deliverable** | A justified, druggability-aware consensus panel of therapeutic target candidates, with a written analytical report |

---

## Repository structure

```
Assignment_2/
├── Datasets/      # Input data and Cytoscape session
├── Figures/       # All exported figures (Figures 1–4, GO plots, Venn diagram, subnetworks)
├── Results/       # Tabular analysis outputs (MCODE summary, GO enrichment, consensus panel)
├── Scripts/       # Analysis scripts (R)
└── Report/        # Written assignment report (Component 3)
```

| Folder | Contents |
|---|---|
| **`Datasets/`** | `deg_results_GSE9750.csv` (input DEG list) · `Module1.2.3_genes.xlsx` (MCODE module gene lists) · `STRING_network_default_node.csv` (exported STRING/Cytoscape node table, incl. MCODE cluster, IDG druggability annotations) · `assign.cys` (full Cytoscape session) |
| **`Figures/`** | `PPI_STRING_Assignment_2.png` (**Figure 1** — full PPI network) · `Module1_subnetwork.pdf`, `Module2_subnetwork.pdf`, `Module3_subnetwork.pdf` (**Figure 2** — MCODE module subnetworks) · `venn_diagram.jpg` (**Figure 3** — cytoHubba consensus overlap) · `Figure4_full_network.pdf` (**Figure 4** — full network, MCODE-colored, consensus targets labeled) · `Module1_GO_Dotplot.pdf`, `Module1_GO_Barplot.pdf`, `Module2_GO_Dotplot.pdf`, `Module2_GO_Barplot.pdf` (GO BP enrichment plots) · `PPI_STRING_network.pdf` (raw Cytoscape network export) |
| **`Results/`** | `MCODE_module_summary.md` (Module 1–3 statistics) · `GO_BP_Module1.csv`, `GO_BP_Module2.csv` (GO BP enrichment tables) · `consensus_target_panel.md` (cytoHubba ranking overlap + druggability annotation) · `venn_result_cytoHubba_top12.txt` (raw 5-way overlap counts) |
| **`Scripts/`** | `GO_enrichment_modules.R` (primary GO enrichment script, `simplify()`-reduced output) · `GO_enrichment_modules_v2.R` (alternative full `enrichGO` script) |
| **`Report/`** | `Assignment_2_Report.md` — full written report: Component 1 network statistics, Component 2 Task 1 layout justification, and all four Component 3 discussion questions |

---

## Workflow summary

### Component 1 — STRING PPI network reconstruction

The filtered DEG list (181 genes) was submitted to STRING (*Homo sapiens*, all interaction
evidence sources active, high confidence ≥ 0.700) to construct a high-confidence PPI network.

| Network statistic | Value |
|---|---|
| Nodes | 181 |
| Edges | 424 |
| Average node degree | 4.69 |
| Average local clustering coefficient | 0.304 |
| PPI enrichment p-value | < 1.0 × 10⁻¹⁶ |

➡ **Figure 1:** [`Figures/PPI_STRING_Assignment_2.png`](Figures/PPI_STRING_Assignment_2.png)

### Component 2 — Network topology mining & target prioritization

1. **Network layout (Task 1).** The STRING network was imported into Cytoscape and arranged
   using the **Prefuse Force Directed Layout** (edge-weighted by STRING combined score) —
   justified in the report as the layout that best separates dense functional communities
   while exposing inter-module bridge proteins. Exported node table:
   [`Datasets/STRING_network_default_node.csv`](Datasets/STRING_network_default_node.csv).

2. **Module detection (Task 2).** MCODE (degree cutoff = 3, k-core = 3) identified three
   high-scoring modules:

   | Module | MCODE score | Nodes | Edges | Dominant biology |
   |---|---|---|---|---|
   | **Module 1** | 18.667 | 19 | 168 | Mitotic cell cycle / chromosome segregation |
   | **Module 2** | 5.667 | 7 | 17 | DNA replication licensing (pre-RC) |
   | **Module 3** | 5.143 | 8 | 18 | Epidermal cornification / keratinocyte differentiation |

   ➡ **Figure 2:** [`Figures/Module1_subnetwork.pdf`](Figures/Module1_subnetwork.pdf)
   (plus Module 2 & 3 subnetworks for completeness)

3. **GO Biological Process enrichment (Task 3).** Performed with `clusterProfiler` on Module 1
   and Module 2 gene sets.
   - **Module 1** → chromosome segregation, mitotic nuclear division, spindle assembly
     checkpoint signaling, cytokinesis ([`Results/GO_BP_Module1.csv`](Results/GO_BP_Module1.csv))
   - **Module 2** → DNA replication initiation/licensing, DNA duplex unwinding,
     double-strand break repair ([`Results/GO_BP_Module2.csv`](Results/GO_BP_Module2.csv))

4. **Target prioritization (Task 4).** Top-12 proteins ranked by five cytoHubba centrality
   metrics (Degree, MCC, MNC, Bottleneck, Eccentricity) were intersected
   ([`Results/venn_result_cytoHubba_top12.txt`](Results/venn_result_cytoHubba_top12.txt)).

   **Consensus core panel (9 genes, 5/5 methods):**
   `CCNB1, CDK1, CENPF, DLGAP5, KIF20A, KIF4A, MELK, PRC1, TOP2A`

   ➡ **Figure 3:** [`Figures/venn_diagram.jpg`](Figures/venn_diagram.jpg)

5. **Full network visualization (Task 5).** Publication-ready export with nodes colored by
   MCODE module membership, un-moduled nodes shown separately, and only the nine consensus
   targets labeled.

   ➡ **Figure 4:** [`Figures/Figure4_full_network.pdf`](Figures/Figure4_full_network.pdf)

### Component 3 — Written report

[`Report/Assignment_2_Report.md`](Report/Assignment_2_Report.md) contains the full analytical
write-up, including Component 1 statistics and Component 2 Task 1 justification, plus
answers to all four discussion questions:

| Question | Topic |
|---|---|
| **Q1** | Does interaction density indicate random co-occurrence or coordinated biological organization? |
| **Q2** | Should a DE protein absent from every detected module still be considered a therapeutic target? |
| **Q3** | Three mechanisms by which the network could compensate for inhibition of the top-ranked consensus protein (TOP2A) |
| **Q4** | A rational framework — integrating topology, functional enrichment, biological plausibility, and druggability — for selecting two candidates for experimental validation (recommendation: **TOP2A + CDK1**) |

---

## Key results at a glance

- **Network is non-random**: PPI enrichment p < 1.0 × 10⁻¹⁶, average clustering coefficient
  0.304 (vs. ~0 expected by chance), with two near-complete subgraphs (Modules 1 & 2).
- **Module 1** (mitotic cell cycle, MCODE score 18.667) dominates the network and hosts every
  member of the consensus target panel.
- **9-gene consensus panel**: CCNB1, CDK1, CENPF, DLGAP5, KIF20A, KIF4A, MELK, PRC1, TOP2A —
  converging across five independent centrality metrics.
- **Top druggable candidates**: TOP2A (Tclin — clinically validated, doxorubicin/etoposide
  target) and CDK1 (Tchem — kinase inhibitors available) are recommended for experimental
  validation.

---

## How to reproduce

GO enrichment analysis (Component 2, Task 3) can be reproduced with:

```r
# Install dependencies (once)
install.packages("BiocManager")
BiocManager::install(c("clusterProfiler", "org.Hs.eg.db", "enrichplot"))

# Run from the repository root
source("Scripts/GO_enrichment_modules.R")
```

This regenerates `Results/GO_BP_Module1.csv`, `Results/GO_BP_Module2.csv`, and the
corresponding dot plots in `Figures/`.

The full Cytoscape session (network import, force-directed layout, MCODE, cytoHubba) can be
reopened from [`Datasets/assign.cys`](Datasets/assign.cys).

---

## Progress checklist

- [x] **Component 1** — STRING PPI network reconstruction, Figure 1, and summary statistics
- [x] **Component 2, Task 1** — Cytoscape layout + justification, exported node table
- [x] **Component 2, Task 2** — MCODE module detection (Modules 1–3), Figure 2
- [x] **Component 2, Task 3** — GO BP enrichment for Module 1 & 2 (script + CSVs + plots)
- [x] **Component 2, Task 4** — cytoHubba ranking overlap, consensus target panel, Figure 3 (Venn diagram)
- [x] **Component 2, Task 5** — Figure 4 (full network, MCODE-colored, consensus targets labeled)
- [x] **Component 3** — written report with all four discussion questions answered
