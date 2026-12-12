# 查新、研究沿革与可主张的范围

检索日期为北京时间 2026 年 12 月 13 日。先核对问题，再以定稿命题比对相关工作。以下区分原论文明确提出的母题、本文选取的子族与证明中提出的工具问题。时间按报告署期、预印本初稿或核对的公开版本标注。

## 一　公开问题

[Gyárfás、Pálvölgyi、Patkós、Wales，2019-03-11](https://arxiv.org/abs/1903.04380)研究无彩虹三角形时给定各色边数的可实现性。[Feffer、Fu、Yan，2019-10-30](https://arxiv.org/abs/1910.13623)改进这一情形的界。[Jun Yan，Warwick 报告，署期 2023-05-19，第 4、31 页](https://warwick.ac.uk/fac/sci/maths/people/staff/yan/distribution_of_colours_in_rainbow_h-free_colourings.pdf#page=31)的前部从连通图出发，最后列出全部退化度二图的增长阶问题。报告署期不能确定网页首次上线时间。

[Wu、Yan，2023-09-11，arXiv:2309.05606v1](https://arxiv.org/abs/2309.05606) 的[定义 1.3、引理 1.4、问题 1.5、定理 1.7–1.9](https://arxiv.org/pdf/2309.05606#page=2)适用于一般图。固定图和正整数颜色数，取最小起点，使每个不低于起点的阶数上，每个总和正确的有序非负整数配额都存在无彩虹副本的实现。允许零配额，副本允许额外边，颜色在全部被选边上互异。无起点时取无穷。原文给退化度二图的范围为 $\Omega_H(k)$ 到 $O(k^{3/2}/\sqrt{\log k})$。没有查到原作者单列本文的二部多重核心、一侧行条件或两类删除问题。本文处理母题中的一个子族。

## 二　最接近的同参数工作

以下同账号公开版本均经 GitHub 官方接口复核。固定链接用于区分重用、严格加强及相邻研究，不能充当独立评议。

| 已有结果 | 本文使用和未使用的内容 |
|---|---|
| [圈和伪森林](https://github.com/QingCaiA/rainbow-cycle-budgets/tree/f1f600d2068642ab07b578e3c26c176befe33749)、[蝴蝶图](https://github.com/QingCaiA/rainbow-windmill-budgets/tree/45f0090aa2c9331c2f289942dd245c82855d8043)、[任意固定风车](https://github.com/QingCaiA/rainbow-friendship-order/tree/706e1e1bccb0d3ab5ae3b02979e114d9d438e67c) | 逐色预算、无向副本、星形和分层方法有先例。许多含环图达到三角形阶，本研究不对所有含环图外推。 |
| [退化度二](https://github.com/QingCaiA/rainbow-degeneracy-two/tree/a07deded2c46a91e369bf4df8b7b286421236b9c)、[极小障碍](https://github.com/QingCaiA/split-obstructions/tree/dba6fbaf930cb03f786b8169257bb1891f3916f7)、[有序划分](https://github.com/QingCaiA/rainbow-quota-separations/tree/6eb414e5caa0d1c5fb2df77e5ce1b7cbe0cc10ae)、[全邻点障碍](https://github.com/QingCaiA/rainbow-cone-obstruction/tree/e19cdb01e460b471b49c12adf6e275c7af6a5a81) | 已有线性充分条件及其逆向失败的例子。本文的二部性施加在细分前的核心，局部密度条件只给匹配上界。没有使用 Split 的逆命题。 |
| [书图](https://github.com/QingCaiA/rainbow-book-quotas/tree/63770dba3aa99f14d206d3d3ae99503dfb4b5ed1)、[局部调色板](https://github.com/QingCaiA/rainbow-triangle-trees/tree/154a10f63f0315b2ee85d79184d6afc6b8335e7e)、[共点书图](https://github.com/QingCaiA/rainbow-book-gluing/tree/25b90c5021e0eb97e23fdc9f39512eaf35f11d05)、[非相邻两端](https://github.com/QingCaiA/rainbow-biclique-quotas/tree/29be077db100d260a7fe0ee16b21e1c094341501) | 已有整行分配、短表、两端入表、单根共同丰富性及 $K_{2,3}$ 与 $K_{2,4}$ 的不同阶。逐根存在性不保证根共享另一侧的同一批点。 |
| [仙人掌](https://github.com/QingCaiA/rainbow-cactus-order/tree/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233)、[七点三角形链](https://github.com/QingCaiA/rainbow-cactus-chains/tree/c63e5d4c37aa4b33aa83ae88769b9818a56e77d0)、[三环链](https://github.com/QingCaiA/rainbow-cycle-corridors/tree/ca5cbb778cd7c2cc741b6fe204103fc8d966ec11) | 已有对数修正的增长阶和不同环长下的分界。本文固定每条原边的替代长度为二，没有假定增长阶只有若干种。 |
| [短路径容量](https://github.com/QingCaiA/rainbow-short-paths/tree/5c91f6319f5fa8799efec52144fe3c017304b102) | 最直接的基线。其 [Orders](https://github.com/QingCaiA/rainbow-short-paths/blob/5c91f6319f5fa8799efec52144fe3c017304b102/Rainbow/Orders.lean) 的 `left` 假设要求一侧至多四点，允许重边。其 [SparseBound](https://github.com/QingCaiA/rainbow-short-paths/blob/5c91f6319f5fa8799efec52144fe3c017304b102/Rainbow/SparseBound.lean) 在最后对转置例外关系调用四阶长方形界。本文保留上界、预算和选中间点的方法，替换这一步并改变各层的损失累计方式。 |
| [均衡书图](https://github.com/QingCaiA/balanced-rainbow-books/tree/3b2e65e496abbeb6fe98450160615b8290c0079c)、[多尺度分组](https://github.com/QingCaiA/rainbow-quota-packing/tree/65ba1bdd7866e1f1e13b2dc4117be87e38bd6e1b) | 前者规定逐点各色度数，已有可删候选点界。后者的列种数约束宿主存在性，允许的损失针对分解。本文对一份向量的每个实现允许同时删除宿主边和有向端点对，量词和删除对象均不同。 |
| [锥树](https://github.com/QingCaiA/rainbow-cone-trees/tree/5447fd8bfdf435a73db15936f04dc81cf409de5e)、[固定 2-树](https://github.com/QingCaiA/rainbow-two-tree-orders/tree/50e6d74f98c8a4d3db984a2d5ae6671891903315) | 处理 2-树、全邻点和特定边数下的分类。本文按一重细分编码，未使用该分类推导新的下界。 |

## 三　逐项比较

**交叉引理、带权计数。** 旧文的逐点小度证明在同一个根的邻域内计数。若直接求和会留下例外关系的总度。本文 [crossing](Rainbow/Crossing.lean#L52) 让两个不同根分别观察对方的小色邻域，在允许交叠的长方形上同时应用两端入表。由此得到每对根至少有一个方向几乎覆盖对方邻域。[weighted_cover](Rainbow/Weighted.lean#L15) 中按 $w_x w_y$ 求和是基本双计数，单独不主张方法新颖性。非均匀额度经 [band 与 trimmed_sum](Rainbow/Allowances.lean#L60) 控制终止项，经 [credit_step](Rainbow/Allowances.lean#L44) 控制分层项。

**单侧删边定理。** [Kővári、Sós、Turán，1954，原刊](https://www.impan.pl/en/publishing-house/journals-and-series/colloquium-mathematicum/all/3/1/94006/on-a-problem-of-k-zarankiewicz)给出经典禁矩形计数。本文继承的有序矩估计不作为新结论。[control_after](Rainbow/Erasure.lean#L36) 只对删除后的单向关系计矩，允许删除集中于少数行。由此可得到与两部大小无关的质量系数。这里的权重放在行及其损失上，未声称改进一般 Zarankiewicz 极值指数。用单一新色遮盖宿主缺边也是简单归约，需另付一个禁色和相应颜色上限。

**细分、阈值及反例。** 两部均大于四时，完整图族的上界单凭包含 $S(K_{4,4})$ 即可得到。一般密度充分条件的上界也早已由短路径容量给出。相同阶的下界方向需要同时可用的任意大固定二部块。旧结果中的单根、三点侧和四点侧无需新证明。本文 [Barrier.family](Rainbow/Barrier.lean#L131) 的作用限于有限质量方法。它未排除通过其他方法强迫非二部核心的一重细分，也没有证明这份专门配额下的最佳删除常数。

**外部相邻结果。**

- [Sudakov、Volec，2015-04-23，第 3 页定理 7](https://arxiv.org/pdf/1504.06176#page=3) 用二边路数 $r$ 控制全局色类上限 $n/(1512r^{3/4})$。即使给固定目标补孤立点，这种对每一色的线性小上限也不能由本构造中 $A=\lfloor n^2/k\rfloor+1$ 得到。[Kim、Kühn、Kupavskii、Osthus，2018-05-22](https://arxiv.org/abs/1805.08424)在局部有界等条件下研究彩虹分解。本文允许大的单色星，按小色总量单独收费。
- [Janzer，2019-06-10](https://arxiv.org/abs/1906.04084)给出完全二部图细分的普通极值边数界。该文按路径长度记细分参数，本文的一重细分对应其长度二。宿主边数条件和没有颜色限制的嵌入无法直接保证全体边色互异。
- [Jiang、Methuku、Yepremyan，2021-06-25](https://arxiv.org/abs/2106.13803)、[Jiang、Letzter、Methuku、Yepremyan，2021-08-19](https://arxiv.org/abs/2108.08814) 和 [Kuang、Wang，2026-02-09，定理 1.4](https://arxiv.org/pdf/2602.08390#page=3) 的团细分使用正常边染色和宿主密度。[Tomon，2022-01-28](https://arxiv.org/abs/2201.12309)还规定细分长度，彩虹结论同样使用正常边染色。本文的输入允许相邻边同色，路径恰长二，规定完全图各色边数，指定两类删除后仍可选端点。
- [Araujo 等，2022-10-21](https://arxiv.org/abs/2210.12291)的彩虹连通问题要求每条路径各自为彩虹，优化使连通成立的颜色数。此处所有路径联合为彩虹。[Grebennikov、Mattos、Szabó，2025-03-21](https://arxiv.org/abs/2503.17334)研究彩虹团互不共边时的团数。[Cao、Lu、Zhang，2026-08-05](https://arxiv.org/abs/2608.04845)研究随机图中无彩虹目标的着色熵。均未提供同一逐色分布下的结论。

## 四　形式化查新与限制

查阅 [Google DeepMind 的公开形式化，固定提交](https://github.com/google-deepmind/formal-papers-2023/tree/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606)。其中 [Defs](https://github.com/google-deepmind/formal-papers-2023/blob/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606/Papers/arxiv_2309_05606/Defs.lean) 以扩展自然数下确界表示阈值，[DegeneracyTwo](https://github.com/google-deepmind/formal-papers-2023/blob/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606/Papers/arxiv_2309_05606/DegeneracyTwo.lean) 已有 `degen2_threshold_upper`、`degen2_finite` 和 `degen2_isBigO`。本库沿用公开上游的 `IsLeast` 写法，不以该外部库为依赖。

检索组合包括作者、题名、2309.05606、rainbow H-free、prescribed colour counts、colour distribution sequence、multiplicities、Gallai、anti-Ramsey、globally bounded、rainbow one-subdivision、balanced subdivision、complete bipartite subdivisions、rainbow connection、rich pairs、forbidden colours、weighted Zarankiewicz、row concentration、resilience、退化度、彩虹细分与配额，并检查美式拼写。GitHub 代码搜索中 `rainbowColorThreshold extension:lean` 与 `"2309.05606" extension:lean` 分别返回 5、6 项，均在上述 DeepMind 项目。`"subdivision" "rainbow" "quota" extension:lean` 的 7 项均为法规文本。`"rainbow H-free" "distribution" extension:tex` 和 `"rich" "1-subdivision" "colour distribution" extension:tex` 未返回结果。近期公开的已知仓库也有漏检，另用官方仓库接口直接核对同账号主分支和固定提交。

Crossref 题名查询前六项均不直接匹配。OpenAlex 被引列表与 Semantic Scholar 查询均返回 429，引用链未能穷尽。未覆盖全部语种、未索引学位论文、会议材料、其他证明助手及同期工作。只把公开材料作为可引用依据。

**结论。** 检索范围内未发现更早给出任意固定二部多重核心下界、上述单向带损失估计与两类删除保证的证明，亦未检出对应全套 Lean 主声明。整数分配、基础矩、不带损失的上界和贪心嵌入有确定先例。数学优先权、组合方法优先权和首次形式化三者均未独立确认。本研究未经外部同行评审。
