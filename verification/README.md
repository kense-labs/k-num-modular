# 有限域契约验证

- 实现提交 `4875907b467fbee33ac9ab7513cbccc4fe2a7a3e`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为模运算引擎，实现平方-乘模幂(mod_pow)与扩展欧几里得模逆元，支持负底数欧几里得归一化，拒绝非正模数与负指数。
- [独立判据及枚举](model.k) 生成 98 个观察值，期望为真的有 60 个，为假的有 38 个。
- 输入边界为底数 -3..3、指数 -1..4 与模数 0..7 的组合，与朴素连乘参考核对模幂结果及非法参数拒绝。
- 契约文件 SHA-256 为 `413b106904734a9be8878a62302a263aaab07d84f8654f11956e88cd6e8a3cf7`。

## 结果

```text
states: 195 generated, 98 distinct, 0 left on queue, depth 2
actions (times enabled): Done=97 Evaluate=97
VERDICT: PASS
states: 197 generated, 99 distinct, 0 left on queue, depth 2
actions (times enabled): Done=98 Evaluate=98
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if modulus <= 0 || modulus > 3037000499 || exp < 0` 改为 `if modulus <= 0 || modulus > 3037000499` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
