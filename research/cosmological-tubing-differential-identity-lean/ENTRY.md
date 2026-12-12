# Atlas 100 · Lean 形式化

**已完成并核验。** [主定理](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean#L32) 证明积分前全部 $(x,X,Y)$ 楔积系数的恒等式。锁定版 Comparator 的[六检查器报告](output/verification/paranoid.json) 为 `accepted`。解答也在没有题面文件的目录中[独立构建通过](output/verification/independent.log)。

[项目与复现](output/README.md) · [双语引理对照](output/PROOF.md) · [来源与许可](input/README.md) · [上游复查](work/UPSTREAM.md) · [阶段记录](work/STATE.md)

## 任务

### 形式化目标

证明 [Theoretical Physics Research Atlas 第 100 题](input/atlas.md)的完整有理微分形式恒等式。以 [Lean 题面](input/Challenge.lean) 与 [原定义](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean) 为准，保留全部隐式参数、量词、假设、方向元组及原有定义。解答须独立于含待证占位符的题面，不增加假设。

### 已有材料

[输入索引](input/README.md) 固定题面、数学证明及依赖版本。[原证明](input/proof.md) 先证明局部消去，再以有限偏序上的容斥求和。接续工作见 [当前状态](work/STATE.md)。

### 资源和权限

* 工作限本单元。原探索单元和 research-atlas-comparator 作为只读参考。临时 Lean 草稿及辅助程序放在 `draft/`。
* 允许在本单元内编辑、验证并分批提交。保留其他工作，勿推送或变更远端。
* 使用 elan 与 Lake，设置 `LEAN_NUM_THREADS=1`。通过 `output/.lake/package-overrides.json` 复用同版本 mathlib 及其依赖，以增量方式构建。

## 证明

固定坐标元组，把带首行的交替和看作一形式上的线性泛函。逐行配对给出局部消去，区域变量对 $X_v$ 的偏导为一，因而可以消去该分母。最后对可达族的删除理想做容斥求和。详见[证明对照](output/PROOF.md)。

## 交付

[正式项目](output/) 包含源码、工具链、依赖锁和核验配置。[核验记录](output/README.md#verification) 给出定理类型、公理依赖、构建与 Comparator 结果。题面是否忠实仍由 Owner 审核。
