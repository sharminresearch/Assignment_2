# Consensus Therapeutic Target Panel (Component 2, Task 4)

Top-12 ranked proteins (within Module 1, the dominant MCODE cluster) were extracted using five
cytoHubba centrality methods: Degree, MCC, MNC, Bottleneck, and Eccentricity. Overlap was
visualized with a Venn diagram (Venn.bioinformatics.psb.ugent.be).

## Ranking overlap (from venn_result_cytoHubba_top12.txt)

| Overlap set | Count | Genes |
|---|---|---|
| **All 5 methods (Degree, Eccentricity, MCC, MNC, Bottleneck)** | 9 | KIF20A, KIF4A, CCNB1, CDK1, MELK, PRC1, TOP2A, CENPF, DLGAP5 |
| Degree, Eccentricity, MCC, MNC (not Bottleneck) | 3 | NUSAP1, CDC20, NEK2 |
| Bottleneck only | 3 | CDKN3, ZWINT, FOXM1 |

## Consensus Core Target Panel (9-way intersection)
**CCNB1, CDK1, CENPF, DLGAP5, KIF20A, KIF4A, MELK, PRC1, TOP2A**

All nine consensus targets are members of Module 1 (mitotic cell-cycle module, MCODE score 18.667),
indicating strong topological–functional concordance: the most centrally connected nodes by
five independent centrality definitions converge on the same densely interconnected
proliferation module.

## Druggability annotation (from STRING node table, target::development level / target::family)

| Gene | IDG development level | Protein family |
|---|---|---|
| TOP2A | Tclin | Enzyme (clinically validated — topoisomerase II, target of doxorubicin/etoposide) |
| CDK1 | Tchem | Kinase (small-molecule inhibitors exist) |
| MELK | Tchem | Kinase (small-molecule inhibitors exist) |
| KIF20A | Tchem | Other |
| CCNB1 | Tchem | Other |
| CENPF | Tbio | Other |
| PRC1 | Tbio | Other |
| DLGAP5 | Tbio | Other |
| KIF4A | Tbio | Other |

Cross-referencing centrality consensus with druggability shows **TOP2A, CDK1, and MELK** are the
most experimentally and pharmacologically tractable members of the consensus panel.
