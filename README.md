# k-num-half

K0168 · 半精度转换 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

binary32 与 binary16 双向位模式转换，保留符号零、无穷和可表示的 NaN 载荷，中点取偶，有限输入舍入为无穷时报溢出。精确模式拒绝损失，失败保留目标。不验证其他平台 NaN 静默化行为。

## 使用与验证

在消费项目运行 `k add kense-labs/k-num-half` 和 `k lock`，然后在源码中使用 `import num_half;`。

[实现](num_half.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

用 Python struct 离线生成 70 个正负 binary32 输入的半精度位模式和损失分类，包括次正规、正规、取偶与溢出边界相邻值，分别测试精确和舍入模式。端到端另枚举全部 65536 个半精度位模式往返。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
