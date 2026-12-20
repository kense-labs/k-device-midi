# k-device-midi

K1136 · 电子乐器消息 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

MIDI 1.0 通道语音消息解码器，解析 NoteOff(0x8n)/NoteOn(0x9n)/CC(0xBn) 与通道号，拒绝数据字节最高位置 1 的非法消息。

## 架构与安装

根门面 [`device_midi.k`](device_midi.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import device_midi;`：

```sh
k add kense-labs/k-device-midi --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](device_midi.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：状态字节 0x70..0xB0 与数据字节 0..128 组合共 36 组 MIDI 解码校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
