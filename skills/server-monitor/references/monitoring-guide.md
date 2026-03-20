# 服务器监控指南

## 概述
本文档提供上海服务器监控系统的详细使用指南和最佳实践。

## 监控架构

### 1. 监控层次
```
┌─────────────────────────────────────┐
│           报警通知层                │
│        (QQBot, Email, Webhook)      │
├─────────────────────────────────────┤
│           分析处理层                │
│    (日志分析, 异常检测, 统计汇总)   │
├─────────────────────────────────────┤
│           数据采集层                │
│ (系统指标, 交易日志, 安全日志, 网络)│
└─────────────────────────────────────┘
```

### 2. 数据流
1. **采集** → 定期执行监控脚本收集数据
2. **分析** → 分析数据并与阈值比较
3. **报警** → 触发报警条件时发送通知
4. **报告** → 生成定期报告和统计

## 监控指标详解

### 系统健康指标
| 指标 | 正常范围 | 警告阈值 | 危险阈值 | 检查频率 |
|------|----------|----------|----------|----------|
| CPU使用率 | <70% | 70-80% | >80% | 5分钟 |
| 内存使用率 | <75% | 75-85% | >85% | 5分钟 |
| 磁盘使用率 | <80% | 80-90% | >90% | 30分钟 |
| 网络丢包率 | <10% | 10-50% | >50% | 5分钟 |
| 系统负载 | <CPU核心数 | 1.5×核心数 | 2×核心数 | 5分钟 |

### 交易日志指标
| 指标 | 正常范围 | 警告阈值 | 检查频率 |
|------|----------|----------|----------|
| 交易成功率 | >95% | 90-95% | 实时 |
| 交易延迟 | <100ms | 100-500ms | 实时 |
| 异常交易数 | <5/小时 | 5-10/小时 | 实时 |
| 失败交易率 | <2% | 2-5% | 实时 |

### 安全日志指标
| 指标 | 正常范围 | 警告阈值 | 检查频率 |
|------|----------|----------|----------|
| 失败登录尝试 | <3/分钟 | 3-5/分钟 | 实时 |
| 可疑IP访问 | 0 | ≥1 | 实时 |
| Mossy事件 | 0 | ≥1 | 实时 |
| 防火墙拦截 | <10/小时 | 10-50/小时 | 实时 |

## 配置指南

### 1. 阈值配置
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

### 2. 报警渠道配置
```json
{
  "alert_channels": {
    "qqbot": "DE4036BA7F58589DD7140F437D3159A5",
    "email": "admin@example.com",
    "webhook": "https://hooks.slack.com/..."
  }
}
```

### 3. 检查频率配置
```json
{
  "check_intervals": {
    "system_health": 300,      // 5分钟
    "transaction_logs": 60,    // 1分钟
    "security_logs": 30,       // 30秒
    "daily_report": 86400     // 24小时
  }
}
```

## 使用示例

### 1. 手动运行监控检查
```bash
# 运行完整系统检查
./scripts/system-check.sh

# 只检查CPU和内存
./scripts/system-check.sh --quick

# 生成详细报告
./scripts/system-check.sh --verbose > report.txt
```

### 2. 测试报警系统
```bash
# 发送测试报警
./scripts/alert-notify.sh --test

# 模拟CPU报警
./scripts/alert-notify.sh --system WARNING CPU 85 80 "CPU使用率持续偏高"

# 模拟交易失败报警
./scripts/alert-notify.sh --transaction CRITICAL "失败交易" 15 "交易失败率超过10%"
```

### 3. 设置定时任务
```bash
# 编辑crontab
crontab -e

# 每5分钟检查系统健康
*/5 * * * * /path/to/skills/server-monitor/scripts/system-check.sh

# 每天8点发送日报
0 8 * * * /path/to/skills/server-monitor/scripts/daily-report.sh

# 每小时检查日志
0 * * * * /path/to/skills/server-monitor/scripts/log-check.sh
```

## 故障排除

### 常见问题

1. **监控脚本无法执行**
   ```bash
   # 检查权限
   chmod +x scripts/*.sh
   
   # 检查依赖
   which jq top free df ping
   ```

2. **报警无法发送**
   ```bash
   # 测试QQBot连接
   openclaw message send --channel qqbot --to "DE4036BA7F58589DD7140F437D3159A5" --message "测试"
   
   # 检查配置文件
   cat config/thresholds.json | jq '.alert_channels'
   ```

3. **监控数据不准确**
   ```bash
   # 手动检查系统指标
   top -bn1 | grep "Cpu(s)"
   free -m
   df -h /
   ping -c 3 8.8.8.8
   ```

### 日志位置
- 系统检查日志: `logs/system-check-*.log`
- 报警发送日志: `logs/alert-sent.log`
- 错误日志: `logs/error.log`

## 最佳实践

### 1. 监控策略
- **分级监控**: 不同重要性的指标使用不同检查频率
- **渐进报警**: 从警告到紧急，避免报警疲劳
- **关联分析**: 结合多个指标判断问题根源

### 2. 性能优化
- 使用缓存减少重复计算
- 批量处理日志分析
- 异步发送报警通知

### 3. 安全考虑
- 保护监控配置文件
- 加密敏感报警信息
- 定期审计监控日志

### 4. 维护计划
- 每月审查监控阈值
- 每季度更新监控脚本
- 每年进行监控系统评估

## 扩展功能

### 1. 添加新监控指标
1. 在 `scripts/system-check.sh` 中添加检查函数
2. 在 `config/thresholds.json` 中添加阈值配置
3. 在 `scripts/alert-notify.sh` 中添加报警函数

### 2. 集成其他系统
- **Prometheus**: 导出监控指标
- **Grafana**: 可视化监控数据
- **ELK Stack**: 日志分析和搜索

### 3. 自动化响应
- 自动重启失败服务
- 自动清理磁盘空间
- 自动封锁恶意IP

---

**最后更新**: 2026-03-19  
**维护者**: 龙龙 🦞  
**适用版本**: 监控技能 v1.0