# 有限域契约验证

- 实现提交 `81f40cd9af7b1e64fa8931fbceef013074a67a97`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为非密码用途 xorshift64，按大端接收八字节非零种子，生成可重放序列和拒绝采样的半开范围值。空范围及种子不足保留状态。未证明完整周期和统计质量，不提供安全熵。
- [独立判据及枚举](model.k) 生成 144 个观察值，期望为真的有 128 个，为假的有 16 个。
- 输入边界为九种初始状态各连续推进十六次，离线独立按 64 个单独位的索引变换计算结果，检查整个状态和未播种时输出保留。端到端另测短种子、零种子、双实例重放和范围检查。
- 契约文件 SHA-256 为 `84caca99e85c0c58ab3e1e8698e292f8711376635c60b6ce002f4418c4193d65`。

## 结果

```text
states: 287 generated, 144 distinct, 0 left on queue, depth 2
actions (times enabled): Done=143 Evaluate=143
VERDICT: PASS
states: 289 generated, 145 distinct, 0 left on queue, depth 2
actions (times enabled): Done=144 Evaluate=144
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `x >> 7` 改为 `x >> 8` 后，第 16 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
