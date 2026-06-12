# Assignment 2 — From Differential Expression to Therapeutic Target Discovery

R for Bioinformatics & Transcriptomic Data Analysis | Department of Biomedical Engineering,
Military Institute of Science and Technology

## Repository structure

- `Datasets/` — input data: DEG list (GSE9750), MCODE module gene lists, STRING network node
  table, Cytoscape session (`assign.cys`)
- `Figures/` — exported network visualizations (PPI STRING network, Module 1/2/3 subnetworks)
- `Results/` — analysis result tables (MCODE module summary, consensus target panel, cytoHubba
  Venn overlap)
- `Scripts/` — analysis scripts (GO enrichment, etc.)
- `Report/` — written assignment report (Component 3)

## Progress status

- [x] Component 1 — STRING PPI network and Figure 1 (network PDF uploaded; summary statistics
  pending)
- [x] Component 2, Task 2 — MCODE module detection (Modules 1–3 identified; seed nodes for
  Module 1 & 2 pending confirmation)
- [x] Component 2, Task 4 — cytoHubba ranking overlap and consensus target panel identified
  (9-gene core panel: CCNB1, CDK1, CENPF, DLGAP5, KIF20A, KIF4A, MELK, PRC1, TOP2A)
- [ ] Component 2, Task 1 — Cytoscape layout justification + node table export
- [x] Component 2, Task 3 — GO BP enrichment (Module 1 & 2) via clusterProfiler (dominant
  processes identified: mitotic chromosome segregation for Module 1, DNA replication
  initiation/licensing for Module 2)
- [ ] Component 2, Task 5 — full network visualization (Figure 4)
- [ ] Component 3 — written report questions
