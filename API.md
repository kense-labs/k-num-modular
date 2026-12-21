# 模运算接口草案

建议导入名为 `num_modular`。以下为讨论用伪签名，未承诺 K ABI。

```text
mod_pow(base: i64, exp: i64, modulus: i64, out: i64&) -> i64
mod_inv(a: i64, modulus: i64, out: i64&) -> i64
mod_norm(a: i64, modulus: i64, out: i64&) -> i64
mod_add(a: i64, b: i64, modulus: i64, out: i64&) -> i64
mod_sub(a: i64, b: i64, modulus: i64, out: i64&) -> i64
mod_mul(a: i64, b: i64, modulus: i64, out: i64&) -> i64
mod_div(a: i64, b: i64, modulus: i64, out: i64&) -> i64
crt_pair(a1: i64, m1: i64, a2: i64, m2: i64, out_r: i64&, out_m: i64&) -> i64
modular_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带精度的数值，首个夹具使用「为模运算构造最小有效带精度的数值，调用 mod_pow。对照组覆盖零、最小正数和边界值」 |
| 成功 | 返回数值与精度信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。溢出或精度不足时显式报告 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
