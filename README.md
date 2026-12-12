# k-id-prng

K0183 · 可播种随机序列 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

非密码用途 xorshift64，按大端接收八字节非零种子，生成可重放序列和拒绝采样的半开范围值。空范围及种子不足保留状态。未证明完整周期和统计质量，不提供安全熵。

## 使用与验证

在消费项目运行 `k add kense-labs/k-id-prng` 和 `k lock`，然后在源码中使用 `import id_prng;`。

[实现](id_prng.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

九种初始状态各连续推进十六次，离线独立按 64 个单独位的索引变换计算结果，检查整个状态和未播种时输出保留。端到端另测短种子、零种子、双实例重放和范围检查。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
