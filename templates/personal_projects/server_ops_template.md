# 🖥️ 上海服务器运维文档模板

## 📋 服务器概览
- **服务器名称**: 上海主服务器
- **主机名**: ecs-vex57xuym2re9l1
- **IP地址**: 36.212.243.88
- **位置**: 上海
- **供应商**: 阿里云ECS
- **创建时间**: {创建日期}
- **负责人**: {负责人姓名}
- **状态**: 🟢 正常运行

## 🏗️ 硬件配置
| 组件 | 规格 | 备注 |
|------|------|------|
| CPU | {型号} {核心数}核 | 当前负载: {负载}% |
| 内存 | {容量}GB | 使用率: {使用率}% |
| 系统盘 | {容量}GB SSD | 使用率: {使用率}% |
| 数据盘 | {容量}GB SSD | 挂载点: /mnt/data |
| 带宽 | {带宽}Mbps | 入向/出向: {流量} |
| 操作系统 | Linux 5.14.0 | CentOS/Rocky Linux |

## 📊 系统状态监控

### 实时状态 (最后更新: {时间})
```bash
# 系统信息
uptime: {运行时间}
load average: {1分钟}, {5分钟}, {15分钟}

# 资源使用
CPU: {使用率}% (用户{用户}% 系统{系统}%)
内存: {已用}/{总量} ({使用率}%)
磁盘: {已用}/{总量} ({使用率}%)
```

### 服务状态
| 服务名称 | 状态 | 端口 | 进程ID | 启动时间 | 监控 |
|---------|------|------|--------|---------|------|
| SSH服务 | 🟢 运行中 | 22222 | {PID} | {时间} | ✅ |
| OpenClaw网关 | 🟢 运行中 | 18789 | {PID} | {时间} | ✅ |
| 量化交易Bot | 🟢 运行中 | - | {PID} | {时间} | ✅ |
| 监控守护进程 | 🟢 运行中 | - | {PID} | {时间} | ✅ |
| fail2ban | 🟢 运行中 | - | {PID} | {时间} | ✅ |
| firewalld | 🟢 运行中 | - | {PID} | {时间} | ✅ |
| Nginx | 🔴 停止 | 80,443 | - | - | ❌ |

## 🔐 安全配置

### SSH安全设置
```bash
# SSH配置
Port: 22222
PasswordAuthentication: no
PermitRootLogin: prohibit-password
PubkeyAuthentication: yes
MaxAuthTries: 3
MaxSessions: 10
```

### 防火墙规则
```bash
# 当前规则
firewall-cmd --list-all

# 开放端口
- 22222/tcp (SSH)
- 18789/tcp (OpenClaw)
- 其他业务端口
```

### 安全工具
1. **fail2ban**: SSH入侵防护
   - 封禁策略: 3次失败 → 封禁1小时
   - 当前封禁IP: {数量}个

2. **系统更新**: 自动安全更新
   ```bash
   # 更新策略
   yum update --security -y
   ```

3. **日志监控**: 实时安全日志分析
   ```bash
   # 监控命令
   journalctl -u sshd -f
   tail -f /var/log/fail2ban.log
   ```

## 📁 目录结构

### 主要目录
```
/
├── root/
│   ├── .openclaw/              # OpenClaw配置
│   │   ├── workspace/          # 工作区文件
│   │   ├── extensions/         # 插件扩展
│   │   └── qqbot/              # QQBot数据
│   ├── .ssh/                   # SSH密钥
│   └── scripts/                # 运维脚本
├── mnt/
│   └── data/                   # 挂载数据盘
│       ├── develop/            # 开发项目
│       ├── logs/               # 日志文件
│       └── backups/            # 备份文件
├── var/
│   ├── log/                    # 系统日志
│   └── www/                    # Web服务
└── etc/
    ├── ssh/                    # SSH配置
    ├── fail2ban/               # fail2ban配置
    └── systemd/                # 服务配置
```

### 重要文件位置
| 文件 | 路径 | 用途 | 备份频率 |
|------|------|------|---------|
| SSH配置 | /etc/ssh/sshd_config | SSH服务配置 | 变更时备份 |
| 防火墙配置 | /etc/firewalld/ | 防火墙规则 | 每周备份 |
| 服务配置 | /etc/systemd/system/ | 服务管理 | 变更时备份 |
| 应用配置 | /root/.openclaw/ | OpenClaw配置 | 每日备份 |
| 交易数据 | /mnt/data/develop/ | 量化交易数据 | 实时备份 |

## 🔄 备份策略

### 自动备份计划
```bash
# 每日备份 (凌晨2点)
0 2 * * * /root/scripts/backup_daily.sh

# 每周全量备份 (周日凌晨3点)
0 3 * * 0 /root/scripts/backup_weekly.sh

# 每月归档备份 (1号凌晨4点)
0 4 1 * * /root/scripts/backup_monthly.sh
```

### 备份内容
1. **配置文件备份**:
   - 系统配置文件 (/etc/)
   - 应用配置文件
   - 服务配置

2. **数据备份**:
   - 数据库数据
   - 交易记录
   - 用户数据

3. **代码备份**:
   - 项目源代码
   - 脚本文件
   - 文档文件

### 备份存储
- **本地存储**: /mnt/data/backups/ (保留30天)
- **云存储**: 阿里云OSS (长期归档)
- **异地备份**: 另一区域ECS (关键数据)

## 🛠️ 运维脚本

### 常用脚本
```bash
# 1. 系统状态检查
/root/scripts/check_system.sh

# 2. 服务重启脚本
/root/scripts/restart_services.sh

# 3. 备份执行脚本
/root/scripts/backup_daily.sh

# 4. 安全扫描脚本
/root/scripts/security_scan.sh

# 5. 日志清理脚本
/root/scripts/clean_logs.sh
```

### 监控脚本示例
```bash
#!/bin/bash
# monitor_system.sh

# 检查CPU
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)

# 检查内存
MEM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}')

# 检查磁盘
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# 发送告警
if (( $(echo "$CPU_USAGE > 80" | bc -l) )); then
    echo "CPU使用率过高: ${CPU_USAGE}%"
    # 发送飞书通知
fi
```

## 🚨 应急预案

### 故障分类
| 故障级别 | 描述 | 响应时间 | 处理人 |
|---------|------|---------|-------|
| P0 紧急 | 服务完全不可用 | 15分钟内 | 主要负责人 |
| P1 严重 | 核心功能受影响 | 1小时内 | 运维人员 |
| P2 一般 | 非核心功能问题 | 4小时内 | 开发人员 |
| P3 轻微 | 不影响业务使用 | 24小时内 | 相关人员 |

### 常见故障处理
#### 1. SSH无法连接
```bash
# 诊断步骤
1. 检查网络连通性: ping 服务器IP
2. 检查防火墙: firewall-cmd --list-ports
3. 检查SSH服务: systemctl status sshd
4. 查看日志: journalctl -u sshd

# 恢复步骤
1. 通过控制台登录
2. 重启SSH服务: systemctl restart sshd
3. 检查配置: sshd -t
```

#### 2. 磁盘空间不足
```bash
# 诊断步骤
1. 查看磁盘使用: df -h
2. 查找大文件: du -sh /* | sort -rh
3. 检查日志文件: find /var/log -size +100M

# 清理步骤
1. 清理日志: journalctl --vacuum-time=7d
2. 删除临时文件: rm -rf /tmp/*
3. 清理Docker: docker system prune -a
```

#### 3. 服务异常停止
```bash
# 诊断步骤
1. 检查服务状态: systemctl status {服务名}
2. 查看日志: journalctl -u {服务名} -n 50
3. 检查资源: top, free, df

# 恢复步骤
1. 重启服务: systemctl restart {服务名}
2. 检查依赖: systemctl list-dependencies {服务名}
3. 查看配置: cat /etc/systemd/system/{服务名}.service
```

## 📈 性能优化

### 系统调优
```bash
# 1. 内核参数优化
vim /etc/sysctl.conf
# 添加优化参数
net.core.somaxconn = 65535
net.ipv4.tcp_max_syn_backlog = 65535
vm.swappiness = 10

# 2. 文件系统优化
# 调整挂载参数
/dev/sda1 / ext4 defaults,noatime,nodiratime 0 0

# 3. 服务优化
# 调整服务资源限制
vim /etc/systemd/system.conf
DefaultLimitNOFILE=65535
```

### 监控优化
1. **监控指标**:
   - 系统资源使用率
   - 服务响应时间
   - 业务关键指标
   - 安全事件数量

2. **告警规则**:
   - CPU > 80% 持续5分钟
   - 内存 > 85%
   - 磁盘 > 90%
   - 服务异常停止

3. **报表生成**:
   - 日报: 每日9点发送
   - 周报: 每周一发送
   - 月报: 每月1号发送

## 📝 变更记录

### 系统变更
| 日期 | 变更类型 | 变更内容 | 执行人 | 影响 | 回滚方案 |
|------|---------|---------|-------|------|---------|
| 2026-03-18 | 安全加固 | SSH端口修改22→22222 | 龙龙 | 高 | 恢复备份配置 |
| 2026-03-18 | 安全加固 | 安装配置fail2ban | 龙龙 | 中 | 卸载fail2ban |
| 2026-03-18 | 安全加固 | 配置防火墙规则 | 龙龙 | 中 | 重置防火墙 |

### 配置变更
| 日期 | 配置文件 | 变更前 | 变更后 | 原因 |
|------|---------|-------|-------|------|
| 2026-03-18 | sshd_config | Port 22 | Port 22222 | 安全加固 |
| 2026-03-18 | sshd_config | PasswordAuthentication yes | no | 安全加固 |
| 2026-03-18 | firewalld | 无规则 | 22222/tcp开放 | 服务访问 |

## 🎯 运维目标

### 短期目标 (1个月内)
1. [ ] 完善监控体系，覆盖所有关键服务
2. [ ] 建立完整的备份恢复流程
3. [ ] 优化系统性能，提升稳定性
4. [ ] 完成安全加固，通过基本安全扫描

### 中期目标 (3个月内)
1. [ ] 实现自动化运维，减少人工干预
2. [ ] 建立灾备系统，提高可用性
3. [ ] 完善文档体系，便于团队协作
4. [ ] 优化成本结构，提高资源利用率

### 长期目标 (6个月内)
1. [ ] 实现智能运维，预测性维护
2. [ ] 建立多区域部署，全球访问优化
3. [ ] 完善安全体系，通过安全认证
4. [ ] 建立运维知识库，培养团队能力

---
**模板版本**: 1.0  
**创建时间**: 2026-03-18  
**适用环境**: 上海生产服务器  
**维护团队**: 系统运维组  
**负责人**: 🦞 龙龙