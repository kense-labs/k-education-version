# 有限域契约验证

- 实现提交 `488e49b6cff3c01b46e28babd78d62ae276c1a9a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为多版本文档切换路由器，按主次版本号精确匹配已发布文档版本，拒绝未发布版本或已下线版本。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 3 个，为假的有 13 个。
- 输入边界为已发布/未发布/下线文档版本组合共 16 组多版本切换验证。
- 契约文件 SHA-256 为 `fdbb3c8bbfef9e39541b81cccaeea501a341858f2e1a169c64ec836ad80dbc10`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if maj[i] == req_maj && min[i] == req_min && active[i] {` 改为 `        if maj[i] == req_maj && min[i] == req_min {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
