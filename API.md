# 可播种随机序列接口草案

建议导入名为 `id_prng`。以下为讨论用伪签名，未承诺 K ABI。

```text
next_uint(input, options) -> Result
prng_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为可播种随机序列构造最小有效标识参数与数据源，调用 next_uint。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

## v0.3.0 新增接口

- `seed_u64(g: Generator&, val: u64) -> i64`: 直接使用非零 `u64` 播种。
- `next_bool(g: Generator&, out: bool&) -> i64`: 生成随机布尔值。
- `next_f64(g: Generator&, out: f64&) -> i64`: 生成 `[0.0, 1.0)` 均匀分布浮点数。
- `range(g: Generator&, lo: i64, hi: i64, out: i64&) -> i64`: 生成 `[lo, hi)` 均匀随机整数。
- `fill_bytes(g: Generator&, out: u8[:]) -> i64`: 用随机字节填充切片。
- `shuffle_i64(g: Generator&, items: i64[:]) -> i64`: 原地 Fisher-Yates 洗牌。
