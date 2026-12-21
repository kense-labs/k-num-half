# 半精度转换接口草案

建议导入名为 `num_half`。以下为讨论用伪签名，未承诺 K ABI。

```text
to_half(x, exact, out) -> i64
from_half(h) -> f32
half_is_nan(h) -> bool
half_is_inf(h) -> bool
half_is_finite(h) -> bool
half_neg(h) -> u16
half_abs(h) -> u16
half_add(a, b, exact, out) -> i64
half_mul(a, b, exact, out) -> i64
half_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带精度的数值，首个夹具使用「为半精度转换构造最小有效带精度的数值，调用 to_half。对照组覆盖零、最小正数和边界值」 |
| 成功 | 返回数值与精度信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。溢出或精度不足时显式报告 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
