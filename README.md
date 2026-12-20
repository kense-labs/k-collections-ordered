# k-collections-ordered

K0082 · 有序映射 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

256 对整数键值，二分定位、覆盖、删除和半开区间查询。

## 架构与安装

公开接口与实现位于 [`collections_ordered.k`](collections_ordered.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_ordered;`：

```sh
k add kense-labs/k-collections-ordered --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_ordered.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举上下界 −2 至 5，核对结果顺序、反向区间和原表。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
