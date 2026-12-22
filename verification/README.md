# 有限域契约验证

- 实现提交 `d29d616afe21feda020dff0c9970666ec8fc9acc`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为非密码用途 xorshift64，按大端接收八字节非零种子，生成可重放序列和拒绝采样的半开范围值。空范围及种子不足保留状态。未证明完整周期和统计质量，不提供安全熵。
- [独立判据及枚举](model.k) 生成 145 个观察值，期望为真的有 129 个，为假的有 16 个。
- 输入边界为九种初始状态各连续推进十六次，离线独立按 64 个单独位的索引变换计算结果，检查整个状态和未播种时输出保留。端到端另测短种子、零种子、双实例重放和范围检查。
- 契约文件 SHA-256 为 `a1a03b7a0f9bfa5f2657762d17bd258ed2c8051ded391fa49e7a47ee30636cd3`。

## 结果

```text
states: 289 generated, 145 distinct, 0 left on queue, depth 2
actions (times enabled): Done=144 Evaluate=144
VERDICT: PASS
states: 291 generated, 146 distinct, 0 left on queue, depth 2
actions (times enabled): Done=145 Evaluate=145
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `x >> 7` 改为 `x >> 8` 后，第 16 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
