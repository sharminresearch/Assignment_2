# MCODE Module Detection Summary (Component 2, Task 2)

Parameters: Degree cutoff = 3, K-core = 3, Haircut = on (default MCODE settings).

| Module / Cluster | MCODE Score | Nodes | Edges | Seed Node | Member genes |
|---|---|---|---|---|---|
| **Module 1** (Cluster 1) | 18.667 | 19 | 168 | **TBD** | ASPM, CCNB1, CDC20, CDK1, CDKN3, CENPF, CEP55, DLGAP5, FOXM1, KIF20A, KIF4A, MELK, NEK2, NUSAP1, PRC1, RRM2, TOP2A, UBE2C, ZWINT |
| **Module 2** (Cluster 2) | 5.667 | 7 | 17 | **TBD** | CDC7, GINS1, GMNN, MCM2, MCM5, MCM6, RFC4 |
| **Module 3** (Cluster 3) | 5.143 | 8 | 18 | **PI3** | CSTA, DSG3, PI3, SPRR1A, SPRR1B, SPRR2D, SPRR3, TGM1 |
| Cluster 4 (not required, 4th-ranked) | 4.000 | 4 | 6 | CXCL12 | CXCL1, CXCL8, CXCL9, CXCL12 |

## Status
- Module 3 seed (PI3) confirmed directly from the exported MCODE node table (MCODE::Node Status = "Seed", score 5.0).
- Cluster 4 seed (CXCL12) confirmed from screenshot of MCODE node table.
- **Module 1 and Module 2 seed nodes are pending** — the corresponding node tables were not retained in the Cytoscape session file. Awaiting gene-level confirmation (full "name"/"display name" of the row marked "Seed" in the MCODE node table for Cluster 1 and Cluster 2).

## Biological annotation
- **Module 1**: cell-cycle / mitotic progression and chromosome segregation genes (kinetochore, spindle, cytokinesis machinery).
- **Module 2**: DNA replication licensing / pre-replication complex (MCM2/5/6, GINS1, CDC7, RFC4, GMNN).
- **Module 3**: epidermal cornification / keratinocyte terminal differentiation (SPRR family, TGM1, PI3, CSTA, DSG3).
