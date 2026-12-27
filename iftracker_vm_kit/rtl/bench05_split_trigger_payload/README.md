# Bench05 Split Trigger and Payload

`ip_a` 产生跨 IP 触发信号，`ip_c` 根据输入数据生成恶意载荷。`ip_b` 同时接收正常数据、恶意载荷和触发信号。触发有效时，恶意版本输出来自 `ip_c` 的载荷。
