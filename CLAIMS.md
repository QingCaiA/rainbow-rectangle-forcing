# 定理到证明的对应表

[论文](PAPER.md) · [逐项声明与传递公理](verification/check.txt) · [查新](PRIORITY.md)

除显式标出者，声明位于 `Rainbow.Routes`。论文的 $h$ 在 `profile_bound` 中名为 `t`。`price q p t` 是 $(8M(q))^p t$。`mass` 与 `volume` 按方向计，`Matches` 对每个标签检查两倍配额。纸面集合差的大小在自然数中截断。以下链接指向定义或定理起始行，完整签名可在核验记录内按全名检索。

| 论文位置 | Lean 声明 | 范围、来源 |
|---|---|---|
| §1、§7 | [Graph.Copy、Graph.Universal](Rainbow/Graph.lean)、[Matches](Rainbow/Simultaneous.lean)、[Middle](Rainbow/Orders.lean#L78) | 继承阈值量词。全图边色互异，反向书写同一条边不算碰撞。最小性用 `IsLeast`。 |
| 定理 1 下界 | [subdivision_budget](Rainbow/Orders.lean#L61)、[routed_copy](Rainbow/Orders.lean#L26) | 一份可实现向量，每种实现，任意准许的两类删除，任意符合尺寸的两张端点映射。无稠密或单侧四点假设。 |
| 定理 1 双侧 | [middle_of_obstruction](Rainbow/Orders.lean#L83)、[middle](Rainbow/Orders.lean#L111)、[many_edges](Rainbow/Orders.lean#L126) | 分别使用无位置分配、局部支撑边数、全体边数。新增一般下界，沿用上界。 |
| 完全二部推论 | [complete_order、both_large](Rainbow/Orders.lean#L135) | 检查 $0<s+t,\ 2(s+t)\le st$，以及 $s,t\ge4$。只在两侧都超过四点时越出已知整族范围。 |
| 定理 2 | [Control](Rainbow/Allowances.lean#L18)、[profile_bound](Rainbow/Estimate.lean#L34)、[bounded_mass](Rainbow/Estimate.lean#L108) | 非均匀行额度及单向条件。精细式保留 $\Delta$ 与 $hn$，简式另需 $hn\le b^2$。 |
| 定理 3 | [control_after](Rainbow/Erasure.lean#L36)、[force_block](Rainbow/Erasure.lean#L66) | 只在删除后关系上应用继承的 [moment](Rainbow/Moment.lean#L14)。允许有向删除。 |
| 引理 4 | [missed](Rainbow/Crossing.lean#L16)、[crossing](Rainbow/Crossing.lean#L52)、[alternative](Rainbow/Crossing.lean#L99) | 根、邻域均可重合。继承两端列表界 [Book.both](Rainbow/Spines.lean)。 |
| 引理 5 | [weighted_cover、weighted_tail](Rainbow/Weighted.lean#L15) | 任意有限索引的非负整数权重，允许零权。应用中单位权重已足够。 |
| 引理 6 | [band](Rainbow/Allowances.lean#L60)、[trimmed_sum](Rainbow/Allowances.lean#L89)、[terminal](Rainbow/Allowances.lean#L132) | 截断引理只涉及数列。终止估计不需总额度上限，也不要求关系无自环。 |
| §4 | [allowance_count、credit_step](Rainbow/Allowances.lean#L22)、[residual、profile_layers](Rainbow/Profile.lean#L14) | 分层中对实际去掉的列数计费。复用 [unlisted](Rainbow/Outside.lean) 的星形计数。 |
| 推论 7 | [masked、Available、survives、masked_caps、masked_loss](Rainbow/Holes.lean#L20)、[Robust、resilient](Rainbow/Holes.lean#L78) | 宿主删除要求对称。候选对删除可以单向。先删后选，所选块独立于禁色表。 |
| §6 | [scale_budget](Rainbow/FanBudget.lean#L138)、[any_budget](Rainbow/AnyBudget.lean#L64)、[simultaneous_budget、cube_fit、robust_budget](Rainbow/Forcing.lean#L17) | 继承两档配额，显式给出 $A$ 和 $k\le8R_0 b$。`simultaneous_budget` 先选向量后量化两部大小。 |
| §6 | [Adj、Placed、realize_copy、place_available](Rainbow/Subdivide.lean)、[Routed、from_block](Rainbow/Orders.lean#L20) | `Placed` 保证中间点和颜色单射。`Routed` 还约束所有跨部原点对和真正用到的宿主边。 |
| §7 | [universal_fence](Rainbow/Allocation.lean#L203)、[routing、capacity、obstruction](Rainbow/PackingLaw.lean) | 继承。压缩路径数严格小于两倍端点数。旧结论不计新增。 |
| 定理 8 | [Barrier.tint](Rainbow/Barrier.lean#L14)、[only_cross](Rainbow/Barrier.lean#L36)、[no_triangle](Rainbow/Barrier.lean#L60)、[obstruction](Rainbow/Barrier.lean#L96)、[family](Rainbow/Barrier.lean#L131) | 每个 $v\ge m+1$ 的显式有限反例，覆盖全部 4-丰富点对。直接证明的是下界、删除上界和无三角形，不是特定配额下的最优常数。 |

退化度的背景事实可参照已公开的 [peel_subdivision、two_neighbours](https://github.com/QingCaiA/rainbow-short-paths/blob/5c91f6319f5fa8799efec52144fe3c017304b102/Rainbow/Limits.lean#L8)。它们不参与本库阈值推理。通用 Lean 主声明以任意有限类型表示，二部核心可有平行边、孤立点及多个连通分支。

## 核验边界

[Audit.lean](Audit.lean) 打印相关定义，并列出每条具名公开定理或引理及其传递公理。最后遍历项目模块实际导出的全部常量，包括私有声明和编译器生成的声明。允许集合为 `propext`、`Classical.choice` 和 `Quot.sound`。[Replay.lean](Replay.lean) 仅从外部导入构建新的基础环境，检查其中不存在项目声明，重送全部项目常量给内核并逐名核对。重复的定理只在类型、证明值、宇宙参数和相关声明清单相同的情况下合并。依赖使用锁定版本和已有编译产物，不声称从零重建 Lean 或整个 Mathlib。
