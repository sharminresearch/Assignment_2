# Assignment 2 — From Differential Expression to Therapeutic Target Discovery

R for Bioinformatics & Transcriptomic Data Analysis | Department of Biomedical Engineering,
Military Institute of Science and Technology

---

## Component 1 — Interaction Landscape Reconstruction Using STRING (20 marks)

### Task 1 — Network statistics

DEG list `Datasets/deg_results_GSE9750.csv` (|logFC| > 1.5, adj.P.Val < 0.05) was submitted to
STRING (multiple proteins search, *Homo sapiens*, all interaction evidence sources active,
high confidence ≥ 0.700). The resulting network was exported to Cytoscape
(`Datasets/assign.cys`) and the node/edge tables (`Datasets/STRING_network_default_node.csv`)
were used to compute the summary statistics below.

| Statistic | Value |
|---|---|
| Number of nodes | 181 |
| Number of edges | 424 |
| Average node degree | 4.69 |
| Average local clustering coefficient | 0.304 |
| PPI enrichment p-value | < 1.0 × 10⁻¹⁶ |

**Figure 1** — `Figures/PPI_STRING_Assignment_2.png` (full STRING PPI network, all evidence
channels active).

---

## Component 2 — Network Topology Mining and Target Prioritization (40 marks)

### Task 1 — Network Analysis & Optimization

The STRING network was imported into Cytoscape and laid out using the **Prefuse Force
Directed Layout** (edge attribute: STRING combined score, used as edge weight).

**Justification:** Force-directed (spring-embedder) algorithms position nodes so that edge
length is inversely proportional to interaction confidence — strongly interacting protein
pairs are pulled close together while weakly connected/unconnected proteins are pushed to the
periphery. For a STRING-derived DEG network this is the appropriate choice because:

- It naturally separates the network into visually distinct, densely interconnected
  communities (the future MCODE modules) without requiring prior clustering.
- Edge-weighting by combined confidence score means the layout itself reflects the strength
  of biological evidence, not just topology.
- Compared to circular or hierarchical layouts, it best reveals which proteins act as
  inter-module bridges (high betweenness) versus module-core hubs (high degree/MCC),
  which is directly relevant to the centrality-based prioritization performed in Task 4.

**Exported node table:** `Datasets/STRING_network_default_node.csv` (181 nodes; includes
STRING display name, database identifier, MCODE cluster/score, IDG `target::development
level`, and `target::family` druggability annotations used in Task 4).

### Task 2 — Module Detection (Degree cutoff = 3, K-core = 3)

| Module / Cluster | MCODE Score | Nodes | Edges | Seed Score | Member genes |
|---|---|---|---|---|---|
| **Module 1** | 18.667 | 19 | 168 | 16.0 | ASPM, CCNB1, CDC20, CDK1, CDKN3, CENPF, CEP55, DLGAP5, FOXM1, KIF20A, KIF4A, MELK, NEK2, NUSAP1, PRC1, RRM2, TOP2A, UBE2C, ZWINT |
| **Module 2** | 5.667 | 7 | 17 | 6.0 | CDC7, GINS1, GMNN, MCM2, MCM5, MCM6, RFC4 |
| **Module 3** | 5.143 | 8 | 18 | 5.0 (seed: PI3) | CSTA, DSG3, PI3, SPRR1A, SPRR1B, SPRR2D, SPRR3, TGM1 |

> Seed-node identities for Module 1 and Module 2 were not retained in the Cytoscape session
> node tables; the seed MCODE scores (16.0 and 6.0 respectively) are reported from the MCODE
> results panel.

**Figure 2** — `Figures/Module1_subnetwork.pdf` (Module 1 subnetwork, publication quality,
clearly labeled). Module 2 and 3 subnetworks are provided as
`Figures/Module2_subnetwork.pdf` and `Figures/Module3_subnetwork.pdf` for completeness.

### Task 3 — Functional Specialization Analysis (GO Biological Process, clusterProfiler)

- **R script:** `Scripts/GO_enrichment_modules.R` (primary, `simplify()`-reduced output) and
  `Scripts/GO_enrichment_modules_v2.R` (full `enrichGO` output)
- **Results:** `Results/GO_BP_Module1.csv`, `Results/GO_BP_Module2.csv`
- **Plots:** `Figures/Module1_GO_Dotplot.pdf`, `Figures/Module1_GO_Barplot.pdf`,
  `Figures/Module2_GO_Dotplot.pdf`, `Figures/Module2_GO_Barplot.pdf`

**Dominant biological processes:**

- **Module 1** (19 genes — ASPM, CCNB1, CDC20, CDK1, CDKN3, CENPF, CEP55, DLGAP5, FOXM1,
  KIF20A, KIF4A, MELK, NEK2, NUSAP1, PRC1, RRM2, TOP2A, UBE2C, ZWINT): top enriched GO BP
  terms are **nuclear/sister chromatid chromosome segregation** (GO:0098813, GO:0000819,
  adj. p ≈ 9 × 10⁻¹⁷–1 × 10⁻¹⁶), **mitotic nuclear division and cell-cycle phase transition**
  (GO:0140014, GO:0044772), **mitotic spindle assembly checkpoint signaling** (GO:0007094,
  GO:0071173/0071174), and **cytokinesis** (GO:0000910, GO:0061640). Module 1 therefore
  represents the **mitotic cell-cycle / chromosome segregation machinery**.

- **Module 2** (7 genes — CDC7, GINS1, GMNN, MCM2, MCM5, MCM6, RFC4): top enriched GO BP
  terms are **regulation of DNA-templated DNA replication / replication initiation**
  (GO:0090329, GO:0006261, GO:0030174, adj. p ≈ 1 × 10⁻¹³–1 × 10⁻¹¹), **DNA duplex unwinding /
  DNA geometric change** (GO:0032508, GO:0032392), and **double-strand break repair via
  homologous recombination / break-induced replication** (GO:0000727, GO:0000724). Module 2
  therefore represents the **pre-replication complex / DNA replication licensing and
  origin-firing machinery**, with secondary involvement in replication-coupled DNA repair.

### Task 4 — Target Prioritization Framework

Top-12 ranked proteins (within Module 1) were extracted by five cytoHubba centrality
measures — Degree, MCC, MNC, Bottleneck, Eccentricity — and compared with a Venn diagram
(`Results/venn_result_cytoHubba_top12.txt`).

| Overlap set | Count | Genes |
|---|---|---|
| All 5 methods (Degree, Eccentricity, MCC, MNC, Bottleneck) | 9 | CCNB1, CDK1, CENPF, DLGAP5, KIF20A, KIF4A, MELK, PRC1, TOP2A |
| Degree, Eccentricity, MCC, MNC (not Bottleneck) | 3 | NUSAP1, CDC20, NEK2 |
| Bottleneck only | 3 | CDKN3, ZWINT, FOXM1 |

**Consensus Core Target Panel (9-gene, 5-way intersection):**
**CCNB1, CDK1, CENPF, DLGAP5, KIF20A, KIF4A, MELK, PRC1, TOP2A**

All nine consensus targets belong to Module 1 (MCODE score 18.667), showing strong
topological–functional concordance.

| Gene | IDG development level | Protein family |
|---|---|---|
| TOP2A | Tclin | Enzyme (topoisomerase II — target of doxorubicin/etoposide) |
| CDK1 | Tchem | Kinase (small-molecule inhibitors exist) |
| MELK | Tchem | Kinase (small-molecule inhibitors exist) |
| KIF20A | Tchem | Other |
| CCNB1 | Tchem | Other |
| CENPF | Tbio | Other |
| PRC1 | Tbio | Other |
| DLGAP5 | Tbio | Other |
| KIF4A | Tbio | Other |

**Figure 3** — `Figures/Venn_consensus_panel.pdf` — five-set Venn diagram (Degree, MCC, MNC,
Bottleneck, Eccentricity) generated from `Results/venn_result_cytoHubba_top12.txt`, showing the
9-gene consensus core (all five methods) and the two 3-gene partial overlaps
(NUSAP1/CDC20/NEK2 — Degree/Eccentricity/MCC/MNC; CDKN3/ZWINT/FOXM1 — Bottleneck only).

### Task 5 — Visualization of the Complete Network (Figure 4)

**Figure 4** — `Figures/Figure4_full_network.pdf` — publication-ready export of the complete
181-node STRING network from Cytoscape. Nodes are colored according to MCODE module
membership (Module 1 — mitotic cell-cycle module; Module 2 — DNA replication module;
Module 3 — epidermal cornification module), with nodes not belonging to any detected module
displayed separately/unclustered. Only the nine consensus target proteins (CCNB1, CDK1,
CENPF, DLGAP5, KIF20A, KIF4A, MELK, PRC1, TOP2A) are labeled, with node size and label scaling
adjusted for readability at publication resolution.

---

## Component 3 — Report Questions (40 marks)

### Question 1 — Does the observed interaction density suggest random co-occurrence or coordinated biological organization?

The reconstructed network (181 nodes, 424 edges) is **not consistent with a random
co-occurrence network**. Three independent lines of STRING-derived evidence support
coordinated biological organization:

1. **PPI enrichment p-value < 1.0 × 10⁻¹⁶.** STRING computes this by comparing the observed
   edge count against the expected edge count for a random set of proteins of the same size
   drawn from the human genome background. A p-value this extreme means the probability of
   observing 424 interactions among 181 randomly chosen proteins is essentially zero — the
   DEG set is massively over-connected relative to chance.

2. **Average degree (4.69) far exceeds the genome-wide background.** With ~19,000 annotated
   human proteins and STRING's typical high-confidence interactome density, a random
   181-protein subset would be expected to yield only a handful of edges (average degree
   close to 0). An observed average degree of 4.69 corresponds to roughly an order of
   magnitude more interactions than expected by chance.

3. **Average local clustering coefficient (0.304), with two near-complete subgraphs
   (Module 1, internal clustering ≈ 0.98) embedded in the network.** Random graphs of
   comparable size and density have clustering coefficients close to 0; the observed value —
   and especially the existence of two MCODE-detected modules that are almost fully connected
   internally — reflects real multiprotein complexes (mitotic apparatus, pre-replication
   complex) rather than scattered, unrelated nodes.

Together, these statistics indicate that the up/down-regulated genes in this cervical
carcinoma signature converge on a small number of tightly coupled, functionally coherent
protein complexes/pathways — i.e., **coordinated biological organization**, not random
co-occurrence.

### Question 2 — Should a DE protein absent from every detected network module still be considered a therapeutic target?

**Yes — it can still be a valid therapeutic target, but it requires a different and generally
weaker line of topological evidence, and should be prioritized with additional, independent
support.**

Network biology distinguishes between several roles a node can play that MCODE-style module
detection does not capture:

- **Date hubs vs. party hubs.** MCODE (and similar density-based algorithms) preferentially
  recover "party hubs" — proteins that interact with many partners simultaneously within one
  stable complex/module. "Date hubs" interact with different partners at different times or
  in different contexts (e.g., transcription factors, signaling adaptors) and therefore form
  sparse, transient connections that fail degree/k-core thresholds and are excluded from any
  module, despite being biologically critical (often as master regulators upstream of several
  modules).

- **Bottlenecks vs. hubs.** A protein can have low degree (few direct neighbors) yet a high
  betweenness centrality — it sits on the shortest paths connecting otherwise-separate parts
  of the network (e.g., bridging Module 1 and Module 2). Removing such a "bottleneck" can
  fragment information/signal flow between modules even though it is not itself densely
  embedded in either one.

- **Incomplete interactome coverage.** STRING/experimental PPI databases are biased toward
  well-studied proteins and certain interaction types (mainly stable physical complexes).
  A protein with strong differential expression but few documented interactions may simply
  reflect under-annotation (e.g., a transcription factor, a non-coding-RNA-associated
  protein, or a recently characterized gene) rather than true biological irrelevance.

- **Upstream regulatory position.** A protein acting several steps "upstream" in a signaling
  cascade may regulate the expression or activity of many module members without being a
  direct physical interactor of any of them, and so never clusters into a PPI module.

**Conclusion:** absence from a detected module lowers confidence relative to the
module-embedded consensus panel (which benefits from convergent topological *and* functional
evidence), but it does **not** disqualify the protein. Such a candidate should be retained as
a *secondary-tier* target and evaluated using orthogonal evidence — magnitude/consistency of
differential expression, pathway/GO annotation, regulatory (TF-target, kinase-substrate)
databases, and prior literature/druggability — before a final prioritization decision is made.

### Question 3 — Three mechanisms by which the network could compensate if the top-ranked consensus protein is inhibited

Across the five cytoHubba metrics (Degree, MCC, MNC, Bottleneck, Eccentricity), the nine
consensus proteins are topologically tied (all Module 1 nodes have degree 18/19 and identical
MCC). Among these, **TOP2A** is selected as the representative "highest-ranked" protein for
this scenario because it is the only member with **Tclin** (clinically validated) druggability
status, making it the most realistic candidate for actual experimental inhibition.

If TOP2A is inhibited, the disease network (Module 1, internal clustering coefficient ≈ 0.98 —
i.e., a near-complete subgraph) could compensate via at least three mechanisms:

1. **Paralog/isoform substitution.** TOP2A has a closely related paralog, **TOP2B**, which
   catalyzes the same DNA-decatenation/topological-relief reaction. Cells can up-regulate or
   functionally substitute TOP2B to maintain DNA replication and mitotic chromosome
   segregation, partially restoring topoisomerase activity even when TOP2A is blocked.

2. **Network rerouting through redundant module hubs (topological degeneracy).** Because
   Module 1 is an almost fully connected subgraph (every member interacts with nearly every
   other member, MCODE score 18.667), the functional output of the module — driving mitotic
   entry/exit and chromosome segregation — is distributed across many co-equal hub proteins
   (CDK1, CCNB1, CDC20, PRC1, KIF20A, KIF4A, CENPF, DLGAP5, MELK, etc.). The loss of one node's
   contribution can be absorbed by the remaining densely interconnected hubs continuing to
   drive the same downstream processes (cell-cycle progression, spindle/cytokinesis
   machinery), i.e., the module has built-in topological robustness to single-node removal.

3. **Compensatory transcriptional feedback / adaptive upregulation.** Cancer cells subjected
   to TOP2A inhibition commonly respond with feedback upregulation of cell-cycle checkpoint
   and DNA-repair genes within the same module (e.g., increased expression of RRM2, FOXM1-
   driven transcriptional programs, or DNA-damage-response genes such as those captured by GO
   terms like "mitotic cell cycle checkpoint signaling"). This adaptive rewiring of gene
   expression can re-establish flux through the cell-cycle network and underlies clinically
   observed chemoresistance to topoisomerase II poisons.

### Question 4 — Rational framework for selecting two candidates for experimental validation

A defensible two-candidate selection should require each candidate to score well across
**all four** of the following axes, while the *pair* should be complementary rather than
redundant:

1. **Network topology.** Restrict the candidate pool to the 9-gene consensus panel
   (CCNB1, CDK1, CENPF, DLGAP5, KIF20A, KIF4A, MELK, PRC1, TOP2A) — proteins independently
   ranked in the top 12 by all five cytoHubba centrality metrics (Degree, MCC, MNC,
   Bottleneck, Eccentricity). These represent the most topologically influential, best-
   connected nodes of the dominant disease module, so perturbing them is expected to have the
   largest network-wide effect.

2. **Functional enrichment.** Prefer candidates whose GO Biological Process annotations span
   the *core* enriched terms of Module 1 (chromosome segregation, mitotic nuclear division,
   spindle assembly checkpoint, cytokinesis) rather than peripheral terms, ensuring the
   chosen targets act on the central biological process driving the module's identity
   (uncontrolled mitotic proliferation in cervical carcinoma).

3. **Biological plausibility.** Favor genes with an established mechanistic link to
   tumorigenesis/cervical carcinoma — e.g., cell-cycle checkpoint kinases and DNA-topology
   enzymes whose overexpression is causally tied to proliferation and genomic instability —
   over genes whose role is mainly structural/scaffolding with less direct causal evidence.

4. **Druggability.** Cross-reference the IDG `target::development level` / `target::family`
   annotations: prioritize **Tclin** (clinically validated target, existing approved drugs)
   and **Tchem** (chemical probes/inhibitors already exist) genes over **Tbio** genes, since
   Tclin/Tchem candidates can move into validation with existing chemical matter, reducing
   time-to-result.

**Applying the framework — recommended pair: TOP2A and CDK1.**

- *TOP2A*: highest druggability tier (**Tclin** — clinically validated target of
  doxorubicin/etoposide), top-9 consensus ranking, core member of the chromosome
  segregation/mitotic-division GO cluster, and a well-established driver of genomic
  instability in solid tumors including cervical carcinoma.
- *CDK1*: **Tchem** (kinase, multiple small-molecule CDK inhibitors in development/clinical
  use), top-9 consensus ranking, master regulator of the G2/M transition (core enriched GO
  term "mitotic nuclear division" / "cell cycle phase transition"), and mechanistically
  upstream of much of Module 1 (its substrates include CCNB1, CDC20, and other module
  members).

The pair is complementary — TOP2A acts on DNA topology/replication stress while CDK1 acts on
the cell-cycle kinase checkpoint — so inhibiting both probes two mechanistically distinct,
non-redundant vulnerabilities of the same proliferative module, maximizing the information
gained from only two experimental validations while both have a realistic path to chemical
tractability.
