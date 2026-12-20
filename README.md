# k-id-prng

K0183 · 可播种随机序列 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

非密码用途 xorshift64，按大端接收八字节非零种子，生成可重放序列和拒绝采样的半开范围值。空范围及种子不足保留状态。未证明完整周期和统计质量，不提供安全熵。

## 架构与安装

公开接口与实现位于 [`id_prng.k`](id_prng.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_prng;`：

```sh
k add kense-labs/k-id-prng --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_prng.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：九种初始状态各连续推进十六次，离线独立按 64 个单独位的索引变换计算结果，检查整个状态和未播种时输出保留。端到端另测短种子、零种子、双实例重放和范围检查。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
