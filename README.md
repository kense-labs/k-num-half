# k-num-half

K0168 · 半精度转换 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

binary32 与 binary16 双向位模式转换，保留符号零、无穷和可表示的 NaN 载荷，中点取偶，有限输入舍入为无穷时报溢出。精确模式拒绝损失，失败保留目标。不验证其他平台 NaN 静默化行为。

## 架构与安装

公开接口与实现位于 [`num_half.k`](num_half.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_half;`：

```sh
k add kense-labs/k-num-half --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_half.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：用 Python struct 离线生成 70 个正负 binary32 输入的半精度位模式和损失分类，包括次正规、正规、取偶与溢出边界相邻值，分别测试精确和舍入模式。端到端另枚举全部 65536 个半精度位模式往返。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
