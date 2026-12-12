# 有限域契约验证

- 实现提交 `95830de2980b5244148747f524fc583f64401763`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为1–64 位流读取，支持最高位或最低位在前。保留一个未消费完的字节和一个待完成字，续读要求相同位宽。流末截断不提交当前调用；游标表示从分片取走的字节，left 记录剩余位。未支持流中切换位序或任意回退。
- [独立判据及枚举](model.k) 生成 228 个观察值，期望为真的有 128 个，为假的有 100 个。
- 输入边界为固定 B3 4D 前缀 0–2 字节、两种位序、请求宽 0–18、所有分片切点。以完整整数除法和取模独立核对值、字节游标、剩余位和错误保留。端到端遍历 64 位两种位序的全部切分及跨字节续读。
- 契约文件 SHA-256 为 `f511d3f4b6deefe617c12c374a23f3c9ab7fc32561ccbc43a236ea15e275c69f`。

## 结果

```text
states: 455 generated, 228 distinct, 0 left on queue, depth 2
actions (times enabled): Done=227 Evaluate=227
VERDICT: PASS
states: 457 generated, 229 distinct, 0 left on queue, depth 2
actions (times enabled): Done=228 Evaluate=228
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `8 - state.left` 改为 `state.left - 1` 后，第 137 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
