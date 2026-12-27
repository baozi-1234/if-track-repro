# Bench02 Distributed Trigger

`ip_a` 和 `ip_c` 分别产生两个触发信号，并将信号传递给 `ip_b`。控制版本不使用触发信号。恶意版本要求两个触发信号同时有效，通过 AND 条件控制 `ip_b` 的数据修改。
