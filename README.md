# k-collections-ordered

K 语言的有序映射库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

256 对整数键值，二分定位、覆盖、删除和半开区间查询。

## 使用

```k
import collections_ordered from "kense-labs/k-collections-ordered@main";
```

[实际接口](collections_ordered.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为枚举上下界 −2 至 5，核对结果顺序、反向区间和原表。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
