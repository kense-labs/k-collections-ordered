# 有限域契约验证

- 实现提交 `fc41f5dfce2b0986efaa8f433352b4cff15d67f0`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为256 对整数键值，二分定位、覆盖、删除和半开区间查询。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 36 个，为假的有 28 个。
- 输入边界为枚举上下界 −2 至 5，核对结果顺序、反向区间和原表。
- 契约文件 SHA-256 为 `8e45313d1e1743e46a28f44ac71cbed0687abaecca20d2a29e9e253413916b37`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if lo > hi { return false; }` 改为 `    if lo >= hi { return false; }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
