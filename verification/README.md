# 有限域契约验证

- 实现提交 `97822e045e10341e3ed9c40f77ce4889399e23ec`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为MIDI 1.0 通道语音消息解码器，解析 NoteOff(0x8n)/NoteOn(0x9n)/CC(0xBn) 与通道号，拒绝数据字节最高位置 1 的非法消息。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 12 个，为假的有 24 个。
- 输入边界为状态字节 0x70..0xB0 与数据字节 0..128 组合共 36 组 MIDI 解码校验。
- 契约文件 SHA-256 为 `19f6f5787e70b24a72fa6ad9334dfa53b2e3da441ca4cb2c76ec3af7d2cf6344`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if d1 >= 128 || d2 >= 128 {` 改为 `    if d1 >= 128 {` 后，第 11 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
