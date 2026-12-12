# Attribution and licences

Copyright © 2026 QingCaiA. Code, verification scripts and build configuration are released under the [MIT licence](LICENSE). The original MIT notice is retained in full. The paper, explanatory text, README files, priority report and proof map are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Give appropriate credit, link the licence and indicate changes. Earlier articles and external dependencies retain their own terms.

Suggested citation — QingCaiA, *Forcing rainbow one-subdivisions by crossing small-colour neighbourhoods*, 13 December 2026, [public source archive](https://github.com/QingCaiA/rainbow-rectangle-forcing). OpenAI Codex contributed to research design, derivations, formal proofs, verification, literature searches and writing. This manuscript has not received independent peer review. No claim of world priority is made.

## Included MIT sources

The sole direct source snapshot is [QingCaiA/rainbow-short-paths at 5c91f6319f5fa8799efec52144fe3c017304b102](https://github.com/QingCaiA/rainbow-short-paths/tree/5c91f6319f5fa8799efec52144fe3c017304b102). Only the public source subset needed here, its MIT licence, build files and verification tools are used. Its [notice](https://github.com/QingCaiA/rainbow-short-paths/blob/5c91f6319f5fa8799efec52144fe3c017304b102/NOTICE.md) documents the provenance of the earlier [book](https://github.com/QingCaiA/rainbow-book-quotas/tree/63770dba3aa99f14d206d3d3ae99503dfb4b5ed1) and [gluing](https://github.com/QingCaiA/rainbow-book-gluing/tree/25b90c5021e0eb97e23fdc9f39512eaf35f11d05) arguments.

* The 38 unchanged modules in `Rainbow/` are Allocation, AnyBudget, Basic, BookGraph, Budget, Charges, Counts, Delete, Embed, EmbedDefs, EmbedGraph, EmbedRings, Fence, Finite, Graph, Harmonic, Packing, PackingLaw, Paired, Payments, Peel, Realize, Rectangle, Return, Shield, Simultaneous, SpineDegree, Spines, Star, Threshold, Tips, Trail, Upper, UpperCuts, UpperGrowth, UpperPlan, UpperPotential and UpperSplit. Some are transitive imports of the earlier graph interface.
* Moment, Outside and Rich retain the general tools from that snapshot and omit the older fourth-moment application. FanBudget exposes additional parameters of the same distribution. Subdivide and Orders adapt the placement, copy and least-threshold arguments. The root imports and audit inventory have changed.
* Profile and Estimate adapt Layers, Outside and SparseBound with new bounds and allowance accounting. Crossing uses the two-list method and adapts the counting setup of the old single-root bound. Erasure uses the earlier moment technique with a different deletion test. Forcing adapts the earlier passage to a witness. Weighted, Allowances, Holes and Barrier supply additional arguments. See [CLAIMS](CLAIMS.md) for the mathematical division.
* The Lake files, toolchain, Git file rules, `Replay.lean` and `verify.py` are retained. The audit traversal is retained with a new inventory. No external proof archive, package build, credential or prior Git history is bundled.

## External packages

[Lean 4.19.0](https://github.com/leanprover/lean4/tree/v4.19.0) and the nine external package revisions in [lake-manifest.json](lake-manifest.json) are required separately. [Mathlib](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/LICENSE), aesop, batteries, Qq, plausible, importGraph, proofwidgets and LeanSearchClient have Apache-2.0 licences. Cli uses MIT. Their licence files remain in their separate checkouts.
