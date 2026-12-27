# Bench01 Cross-IP Trigger

`ip_a` 将输入数据和触发信号传递给 `ip_b`。控制版本中，`ip_b` 直接输出输入数据。恶意版本中，`ip_b` 在触发信号有效时对数据执行 XOR 修改，形成跨 IP 触发路径。
