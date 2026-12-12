# Lean 形式化

## 任务

### 形式化目标

证明 [Theoretical Physics Research Atlas 第 100 题](input/atlas.md)的完整有理微分形式恒等式。以 [Lean 题面](input/Challenge.lean) 与 [原定义](output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Definition.lean) 为准，保留全部隐式参数、量词、假设、方向元组及原有定义。解答须独立于含待证占位符的题面，不增加假设。

### 已有材料

[输入索引](input/README.md) 固定题面、数学证明及依赖版本。[原证明](input/proof.md) 先证明局部消去，再以有限偏序上的容斥求和。接续工作见 [当前状态](work/STATE.md)。

### 资源和权限

* 工作限本单元。原探索单元和 research-atlas-comparator 作为只读参考。临时 Lean 草稿及辅助程序放在 `draft/`。
* 允许在本单元内编辑、验证并分批提交。保留其他工作，勿推送或变更远端。
* 使用 elan 与 Lake，设置 `LEAN_NUM_THREADS=1`。通过 `output/.lake/package-overrides.json` 复用同版本 mathlib 及其依赖，以增量方式构建。

## 证明推进

先核对已存在的形式化成果及适用的库声明，再分离管族的有限组合结构、行列式交错性及能量微分。全程使用 Lean 核验，不加入计算公理。把未完成证明和有用的辅助材料保存在 `draft/`。在 [当前状态](work/STATE.md) 记录阶段成果、未完成步骤和复核入口。

## 交付

[正式项目](output/) 包含源码、工具链、依赖锁和核验配置。记录实际完整定理、符号和证明对应、公理依赖、构建和 Comparator 核验结果，标明所用环境和复现方式。题面是否忠实仍由 Owner 审核。
