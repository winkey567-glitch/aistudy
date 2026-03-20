# 服务器监控技能 - 龙龙专用版

## 描述
专为上海服务器设计的全方位监控技能，包含系统健康、交易日志、安全日志监控和实时报警。

## 激活时机
当用户需要：
- 检查服务器状态
- 监控交易日志
- 查看安全事件
- 设置监控告警
- 生成监控报告

## 技能目录结构
```
server-monitor/
├── SKILL.md              # 技能说明文件
├── scripts/              # 监控脚本
│   ├── system-check.sh   # 系统健康检查
│   ├── log-analyzer.py   # 日志分析
│   └── alert-notify.sh   # 报警通知
├── config/               # 配置文件
│   └── thresholds.json   # 监控阈值
└── references/           # 参考文档
    └── monitoring-guide.md
```

## 核心功能

### 1. 系统健康监控
- CPU使用率监控
- 内存使用监控
- 磁盘空间监控
- 网络连接监控
- 进程状态监控

### 2. 交易日志监控
- 交易频率统计
- 异常交易检测
- 失败率计算
- 交易延迟监控

### 3. 安全日志监控
- 登录尝试监控
- 可疑活动检测
- Mossy安全事件
- 防火墙状态

### 4. 报警通知
- QQBot实时通知
- 阈值触发报警
- 每日健康报告
- 紧急情况立即通知

## 使用方法

### 快速检查
```bash
# 运行完整监控检查
./scripts/system-check.sh

# 分析今日日志
./scripts/log-analyzer.py --date $(date +%Y-%m-%d)

# 发送测试报警
./scripts/alert-notify.sh --test
```

### 配置监控阈值
编辑 `config/thresholds.json`：
```json
{
  "cpu_threshold": 80,
  "memory_threshold": 85,
  "disk_threshold": 90,
  "login_attempts_threshold": 5,
  "transaction_failure_threshold": 5
}
```

## 报警规则
1. **紧急报警**（立即通知）：
   - CPU负载 > 90% 持续5分钟
   - 内存使用 > 95%
   - 磁盘使用 > 95%
   - 异常登录尝试 > 10次/分钟

2. **警告报警**（每小时汇总）：
   - CPU负载 > 80% 持续10分钟
   - 内存使用 > 85%
   - 磁盘使用 > 90%
   - 交易失败率 > 5%

3. **日常报告**（每日一次）：
   - 24小时系统状态汇总
   - 交易统计报告
   - 安全事件总结

## 集成到OpenClaw
将此技能目录复制到：
- `~/.openclaw/extensions/` 或
- `~/.local/share/pnpm/global/5/.pnpm/openclaw@2026.3.13_@napi-rs+canvas@0.1.96_@types+express@5.0.6/node_modules/openclaw/extensions/`

然后重启OpenClaw服务。

## 维护说明
- 定期检查监控阈值是否合适
- 更新报警联系人信息
- 备份监控日志
- 定期审查安全规则

---

**创建者：** 龙龙 🦞
**创建时间：** 2026-03-19
**适用服务器：** 上海服务器 ecs-vex57xuym2re9l1