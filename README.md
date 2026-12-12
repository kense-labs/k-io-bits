# k-io-bits

K0009 · 位流操作 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

1–64 位流读取，支持最高位或最低位在前。保留一个未消费完的字节和一个待完成字，续读要求相同位宽。流末截断不提交当前调用；游标表示从分片取走的字节，left 记录剩余位。未支持流中切换位序或任意回退。

## 使用与验证

在消费项目运行 `k add kense-labs/k-io-bits` 和 `k lock`，然后在源码中使用 `import io_bits;`。

[实现](io_bits.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

固定 B3 4D 前缀 0–2 字节、两种位序、请求宽 0–18、所有分片切点。以完整整数除法和取模独立核对值、字节游标、剩余位和错误保留。端到端遍历 64 位两种位序的全部切分及跨字节续读。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
