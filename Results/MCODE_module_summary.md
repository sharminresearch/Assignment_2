# MCODE Module Detection Summary (Component 2, Task 2)

Parameters: Degree cutoff = 3, K-core = 3, Haircut = on (default MCODE settings).

| Module / Cluster | MCODE Score | Nodes | Edges | Seed Score | Member genes |
|---|---|---|---|---|---|
| **Module 1** (Cluster 1) | 18.667 | 19 | 168 | 16.0 | ASPM, CCNB1, CDC20, CDK1, CDKN3, CENPF, CEP55, DLGAP5, FOXM1, KIF20A, KIF4A, MELK, NEK2, NUSAP1, PRC1, RRM2, TOP2A, UBE2C, ZWINT |
| **Module 2** (Cluster 2) | 5.667 | 7 | 17 | 6.0 | CDC7, GINS1, GMNN, MCM2, MCM5, MCM6, RFC4 |
| **Module 3** (Cluster 3) | 5.143 | 8 | 18 | 5.0 (seed gene: PI3) | CSTA, DSG3, PI3, SPRR1A, SPRR1B, SPRR2D, SPRR3, TGM1 |
| Cluster 4 (not required, 4th-ranked) | 4.000 | 4 | 6 | 3.0 (seed gene: CXCL12) | CXCL1, CXCL8, CXCL9, CXCL12 |

## Status
- Seed node identities for Module 1 and Module 2 are not reported (the corresponding node
  tables were not retained in the Cytoscape session file); seed MCODE scores (16.0 and 6.0,
  respectively) are reported from the MCODE results panel instead.

## Biological annotation
- **Module 1**: cell-cycle / mitotic progression and chromosome segregation genes (kinetochore, spindle, cytokinesis machinery).
- **Module 2**: DNA replication licensing / pre-replication complex (MCM2/5/6, GINS1, CDC7, RFC4, GMNN).
- **Module 3**: epidermal cornification / keratinocyte terminal differentiation (SPRR family, TGM1, PI3, CSTA, DSG3).
