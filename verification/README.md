# 有限域契约验证

- 实现提交 `8ca7b8fbc4c4548610dd602d62a731f6990df4ee`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为密码敏捷与后量子迁移策略引擎：NIST 安全级别 (L1/L3/L5) 评估、CNSA 2.0 合规审查（要求 ML-KEM-1024 + ML-DSA-87）与跨纪元抗降级保护。
- [独立判据及枚举](model.k) 生成 300 个观察值，期望为真的有 71 个，为假的有 229 个。
- 输入边界为策略模式 (0=混合过渡/1=强制PQC/2=CNSA2.0/3=非法) x KEM算法 (0..4) x SIG算法 (0..4) x 前纪元级别 (0/1/3) 共 300 组策略状态。
- 契约文件 SHA-256 为 `89f6900f2425aed179c142127ed26983089f65cc0f1de508051e36ed4490910a`。

## 结果

```text
states: 599 generated, 300 distinct, 0 left on queue, depth 2
actions (times enabled): Done=299 Evaluate=299
VERDICT: PASS
states: 601 generated, 301 distinct, 0 left on queue, depth 2
actions (times enabled): Done=300 Evaluate=300
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if eff_level < min_req || eff_level < prev_epoch_level {` 改为 `    if eff_level < min_req && eff_level < prev_epoch_level {` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
