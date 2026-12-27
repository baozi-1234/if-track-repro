# Bench07 AXI4-Lite Eavesdropping

该测试集实现一个包含 RAM 从设备和 SHA256 从设备的 32 位共享数据通路。两个从设备同时接收 `WDATA`、`WSTRB` 和复位信号。正常版本的 RAM 写使能由 `ram_sel` 控制。恶意版本将 RAM 写使能改为 `ram_sel || 1'b1`，使 RAM 绕过总线选择条件接收数据。四字节文件分别暴露 RAM 的四个字节输出。
