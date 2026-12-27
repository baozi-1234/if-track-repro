# Bench06 Delayed Trigger

`ip_a` 使用两位寄存器保存触发信号，并将延迟后的信号输出给 `ip_b`。控制版本只输出正常数据。恶意版本在延迟触发后对 `ip_b` 的数据执行 XOR 修改。
