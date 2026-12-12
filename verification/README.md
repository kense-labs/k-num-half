# 有限域契约验证

- 实现提交 `c01f5d083bee1f2d10f2095c0d35ef32bc1f4689`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为binary32 与 binary16 双向位模式转换，保留符号零、无穷和可表示的 NaN 载荷，中点取偶，有限输入舍入为无穷时报溢出。精确模式拒绝损失，失败保留目标。不验证其他平台 NaN 静默化行为。
- [独立判据及枚举](model.k) 生成 140 个观察值，期望为真的有 76 个，为假的有 64 个。
- 输入边界为用 Python struct 离线生成 70 个正负 binary32 输入的半精度位模式和损失分类，包括次正规、正规、取偶与溢出边界相邻值，分别测试精确和舍入模式。端到端另枚举全部 65536 个半精度位模式往返。
- 契约文件 SHA-256 为 `5cb6823bb2ffc565d96daef83cb9e3c20f5cac3ab0d3baa237abc5336541ffbd`。

## 结果

```text
states: 279 generated, 140 distinct, 0 left on queue, depth 2
actions (times enabled): Done=139 Evaluate=139
VERDICT: PASS
states: 281 generated, 141 distinct, 0 left on queue, depth 2
actions (times enabled): Done=140 Evaluate=140
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `rest * 2 > divisor` 改为 `rest * 2 >= divisor` 后，第 12 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
