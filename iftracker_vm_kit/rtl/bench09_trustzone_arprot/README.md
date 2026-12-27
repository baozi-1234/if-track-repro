# Bench09 TrustZone ARPROT

该测试集实现 Master ARPROT 到 Slave ARPROT 的互连。正常版本直接传递三位 ARPROT 信号。Cut 版本将 ARPROT[1] 固定为零。AND 版本使用 `master_arprot[1] && attack_trigger` 生成 Slave ARPROT[1]。MUX 版本根据 `attack_trigger` 在零值和 Master ARPROT[1] 之间切换。scalar 文件将三位信号拆分为独立端口，用于位级数据流分析。
