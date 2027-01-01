# Forcing rainbow one-subdivisions of bipartite multigraphs

[Paper and proofs](PAPER.md) · [中文成果说明](README.zh-CN.md) · [Proof map](CLAIMS.md) · [Prior work](PRIORITY.md) · [Verification](verification/check.txt)

For every fixed finite bipartite multigraph $F$, a single list of colour counts can force a rainbow one-subdivision $S(F)$ in every realization. Each edge of $F$ is replaced by its own path of length two. Parallel edges and isolated vertices are allowed, with no size restriction on either part.

For each sufficiently large $k$, the forcing list is realizable and has $k$ entries for a complete graph on $\lfloor k^{4/3}/L_F\rfloor$ vertices, where $L_F$ is a positive constant depending only on $F$.

If a nonempty set of $u$ original vertices supports at least $2u$ edges with multiplicities, then
$$
 g(S(F),k)=\Theta_F(k^{4/3}).
$$
This includes $S(K_{s,t})$ for all fixed $s,t\ge4$. In [Wu and Yan's formulation](https://arxiv.org/pdf/2309.05606#page=2), $g$ is the least starting order from which every ordered nonnegative distribution has a rainbow-free realization. The [earlier short-path result](https://github.com/QingCaiA/rainbow-short-paths/tree/5c91f6319f5fa8799efec52144fe3c017304b102) supplied the upper bound and treated cores with one side of size at most four. The extension here concerns the forcing direction.

## Proof components and hypotheses

| Input | Output |
|---|---|
| Small colour classes and hitting lists off a directed relation | [A bound across two neighbourhoods](Rainbow/Crossing.lean#L52) and its [weighted form](Rainbow/Weighted.lean#L43) |
| One-sided row concentration at each scale, with nonuniform allowances | [A small-colour mass bound](Rainbow/Estimate.lean#L34) |
| Enough small-colour mass, with caps and finite size conditions | [A block surviving ordered pair deletions](Rainbow/Erasure.lean#L66), also [with missing host edges](Rainbow/Holes.lean#L82) |
| A fixed forbidden-colour allowance | [One distribution valid for all admissible block sizes](Rainbow/Forcing.lean#L17) |
| Bipartite edge maps | [Robust subdivision embedding](Rainbow/Orders.lean#L61) and [thresholds under a density condition](Rainbow/Orders.lean#L111) |
| A test for overly strong extensions | [A family with no triangle of 4-rich pairs](Rainbow/Barrier.lean#L131) |

The finite bound distinguishes actual host edges from ordered candidate pairs of branch vertices. A counterexample limits the latter deletion scale for the finite mass principle. The results leave general degeneracy-two graphs, other subdivision cores and optimal constants open here.

## Reproduction

Use Python 3.10 or later, Git and [Lean 4.19.0](lean-toolchain) on the command path. The Mathlib revision is `c44e0c8ee63ca166450922a373c7409c5d26b00b`. The [manifest](lake-manifest.json) pins all nine external packages. With an existing matching Lake package directory containing the compiled dependencies, run from this repository

```sh
python verify.py --packages PATH_TO_PACKAGES
```

With a fresh checkout and elan, the usual setup for the local package directory is

```sh
lake exe cache get
python verify.py
```

The verification run reported here used the existing-package option. No project build output is reused. Add `--record` to write the log after all checks succeed. Compare the source digests at the end of [check.txt](verification/check.txt). Exact ordering of independent declarations may vary.

The script checks package revisions and tracked cleanliness, source inventory, the Lean version and diagnostics. It compiles one module at a time with one Lean thread into a fresh temporary directory. [Audit](Audit.lean) prints the definitions, types and axioms of the named results and audits all project constants transitively. Only `propext`, `Classical.choice` and `Quot.sound` are allowed. [Replay](Replay.lean) resubmits all project declarations to a kernel environment initially containing only external imports. Unsafe and partial declarations and new project axioms are rejected. The inherited sibling equation lemma is merged only after structural identity checks. Source hashes must stay fixed through the run. External package objects and the pinned Lean executable form the verification base.

The recorded run covers 54 project modules, 259 named public theorems and lemmas, and 965 distinct project declarations including 756 theorem declarations. The counts include inherited code and generated auxiliaries.

QingCaiA · 13 December 2026 · With OpenAI Codex. Code under [MIT](LICENSE), paper and documentation under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). [Source credits](NOTICE.md). No independent peer review or priority determination.
