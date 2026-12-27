# Bench08 AXI4-Lite Delayed Sneaky Path

`sha256_asset` 根据输入数据生成受保护的 Asset。恶意版本中的 `covert_channel` 使用计数器延迟触发，计数达到 `10000` 后将 Asset 传递到 `covert_output`。控制版本始终将 `covert_output` 固定为零。
