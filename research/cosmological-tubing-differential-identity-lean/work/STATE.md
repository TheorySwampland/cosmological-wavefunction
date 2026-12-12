# 核验进度

**状态为已完成。** [复现说明](../output/README.md) · [双语引理对照](../output/PROOF.md) · [上游复查](UPSTREAM.md)。

目标与输入见[入口](../ENTRY.md)。以下时间均为 UTC，按单元内正式证明源码的物理行数统计，含注释和空行，扣除原题定义、题面、核验程序与外部依赖。共享账号的额度变化不归算到本项。

## 2026-12-12

* 02:17 接续 `5b2c8b4`、`9d7d180` 及未提交的两个模块。共 371 行。[Family.lean](../output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Family.lean) 证明暴露点分割和同时删除规则。按 `72201c4` 原字节核对题面、定义、Atlas 条目和工具链，按 `14945b1` 比对原稿。单线程增量构建 `Cancellation` 成功。原样提交 [Removal.lean](../output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Removal.lean) 和 [Cancellation.lean](../output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Cancellation.lean) 为 `2c5384c`，计入接续基线。
* 02:21 增量构建 [Wedge.lean](../output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Wedge.lean) 成功，净增 129 行，共 500 行。`Cover.kappa_child`、`Cover.kappa_vertex` 和 `cancel_removal` 均只依赖 `propext`、`Classical.choice`、`Quot.sound`。对原顶点顺序直接作行变换，得到原稿式 (7)。待接能量微分、总定理与 Comparator，无外部阻塞。
* 02:23–02:24 [Energy.lean](../output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Energy.lean) 和 [Differential.lean](../output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Differential.lean) 编译成功。新增 156 行，共 656 行。证明 $\partial_{X_v} R_{\sigma,v}=1$，以可加映射 $f\mapsto df-fb_Q$ 推出式 (9) 和局部式 (2)。
* 02:25–02:26 [Solution.lean](../output/ResearchAtlas/Atlas0100CosmologicalTubingDifferentialIdentity/Solution.lean) 构建成功。新增 46 行，合计 702 行，接续净增 331 行。打印的类型保留原题全部量词及假设。主定理仅用三标准公理。首次 `lake comparator --inadvisably-no-sandbox --json` 在本机增量工程返回 `accepted`。下一步独立重建单元、加强复核并整理说明。
* 02:27–02:28 从 `fe07485601ead6ff7265949e9c4585eb7c471a9d` 导出源码，只在新项目的 `.lake/` 中预置包路径覆盖，重建题面与解答。设置 `LEAN_NUM_THREADS=1`，以低优先级运行 `lake comparator --paranoid --inadvisably-no-sandbox --json`，约 50 秒完成，[全部六个检查器通过](../output/verification/paranoid.json)。检查器由 Lake 依次调度，外部检查器可自行多线程。审计日志与首次运行相同。
* 02:29–02:31 另证[边系数、实际分母与非零混合系数](../output/verification/Scope.lean)。核查九个依赖版本，保存许可证、日志与共享缓存恢复脚本，提交 `83bab28`。核验用 Lean 文件 109 行，均不计入 702 行正式证明。
* 02:31–02:32 从 `83bab28` 仅导出 `output/` 和 `input/license/`，没有题面或既有构建目录。按锁恢复共享依赖，`lake build` 重建原定义及七个证明模块，未生成题面模块。两份审计输出分别与留档逐字一致，见[日志](../output/verification/independent.log)。
* 02:32–02:38 整理双语引理映射、近期上游及文献边界。核对输入、源码和报告的[校验清单](../output/verification/source.sha256)。正式证明仍为 702 行，接续净增 331 行。无遗留证明或外部阻塞，未修改题面仓或发布到远端。
