# 有序映射接口草案

建议导入名为 `collections_ordered`。以下为讨论用伪签名，未承诺 K ABI。

```text
lower(m, key) -> i64
put(m, key, v) -> bool
get(m, key, out) -> bool
contains(m, key) -> bool
erase(m, key) -> bool
min_key(m, out) -> bool
max_key(m, out) -> bool
clear(m)
is_empty(m) -> bool
range_entries(m, lo, hi, out) -> bool
ordered_diagnostic(lo, hi) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 元素序列与操作，首个夹具使用「为有序映射构造最小有效元素序列与操作，调用 range_entries。对照组覆盖空集、重复键与相同哈希」 |
| 成功 | 返回查询结果和容器状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法操作不得破坏已有元素 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
