#!/bin/bash

# 服务器系统健康检查脚本
# 龙龙监控技能专用

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 配置文件路径
CONFIG_DIR="$(dirname "$0")/../config"
THRESHOLDS_FILE="$CONFIG_DIR/thresholds.json"

# 加载阈值配置
if [ -f "$THRESHOLDS_FILE" ]; then
    CPU_THRESHOLD=$(jq -r '.cpu_threshold // 80' "$THRESHOLDS_FILE")
    MEMORY_THRESHOLD=$(jq -r '.memory_threshold // 85' "$THRESHOLDS_FILE")
    DISK_THRESHOLD=$(jq -r '.disk_threshold // 90' "$THRESHOLDS_FILE")
else
    CPU_THRESHOLD=80
    MEMORY_THRESHOLD=85
    DISK_THRESHOLD=90
fi

# 日志文件
LOG_DIR="$(dirname "$0")/../logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/system-check-$(date +%Y%m%d-%H%M%S).log"

# 记录日志函数
log() {
    local level=$1
    local message=$2
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] [$level] $message" | tee -a "$LOG_FILE"
}

# 检查CPU使用率
check_cpu() {
    local cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
    local cpu_usage_int=${cpu_usage%.*}
    
    log "INFO" "CPU使用率: ${cpu_usage}%"
    
    if [ "$cpu_usage_int" -gt "$CPU_THRESHOLD" ]; then
        log "WARNING" "CPU使用率超过阈值: ${cpu_usage}% > ${CPU_THRESHOLD}%"
        echo "❌ CPU使用率过高: ${cpu_usage}%"
        return 1
    else
        log "INFO" "CPU使用率正常"
        echo "✅ CPU使用率正常: ${cpu_usage}%"
        return 0
    fi
}

# 检查内存使用率
check_memory() {
    local mem_total=$(free -m | awk '/^Mem:/{print $2}')
    local mem_used=$(free -m | awk '/^Mem:/{print $3}')
    local mem_usage=$((mem_used * 100 / mem_total))
    
    log "INFO" "内存使用率: ${mem_usage}% (${mem_used}MB/${mem_total}MB)"
    
    if [ "$mem_usage" -gt "$MEMORY_THRESHOLD" ]; then
        log "WARNING" "内存使用率超过阈值: ${mem_usage}% > ${MEMORY_THRESHOLD}%"
        echo "❌ 内存使用率过高: ${mem_usage}%"
        return 1
    else
        log "INFO" "内存使用率正常"
        echo "✅ 内存使用率正常: ${mem_usage}%"
        return 0
    fi
}

# 检查磁盘使用率
check_disk() {
    local disk_usage=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
    
    log "INFO" "根分区磁盘使用率: ${disk_usage}%"
    
    if [ "$disk_usage" -gt "$DISK_THRESHOLD" ]; then
        log "WARNING" "磁盘使用率超过阈值: ${disk_usage}% > ${DISK_THRESHOLD}%"
        echo "❌ 磁盘使用率过高: ${disk_usage}%"
        return 1
    else
        log "INFO" "磁盘使用率正常"
        echo "✅ 磁盘使用率正常: ${disk_usage}%"
        return 0
    fi
}

# 检查网络连接
check_network() {
    local ping_result=$(ping -c 3 8.8.8.8 2>/dev/null | grep "packet loss" | awk '{print $6}' | tr -d '%')
    
    if [ -z "$ping_result" ] || [ "$ping_result" -eq 100 ]; then
        log "ERROR" "网络连接失败"
        echo "❌ 网络连接失败"
        return 1
    elif [ "$ping_result" -gt 50 ]; then
        log "WARNING" "网络丢包率较高: ${ping_result}%"
        echo "⚠️  网络丢包率较高: ${ping_result}%"
        return 2
    else
        log "INFO" "网络连接正常"
        echo "✅ 网络连接正常"
        return 0
    fi
}

# 检查关键进程
check_processes() {
    local critical_processes=("sshd" "systemd" "dockerd" "containerd")
    local missing_processes=()
    
    for process in "${critical_processes[@]}"; do
        if ! pgrep -x "$process" >/dev/null 2>&1; then
            missing_processes+=("$process")
            log "WARNING" "关键进程未运行: $process"
        fi
    done
    
    if [ ${#missing_processes[@]} -eq 0 ]; then
        log "INFO" "所有关键进程运行正常"
        echo "✅ 所有关键进程运行正常"
        return 0
    else
        log "ERROR" "以下关键进程未运行: ${missing_processes[*]}"
        echo "❌ 关键进程缺失: ${missing_processes[*]}"
        return 1
    fi
}

# 生成报告
generate_report() {
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    local hostname=$(hostname)
    local uptime=$(uptime -p)
    
    echo ""
    echo "========================================="
    echo "       服务器健康检查报告"
    echo "========================================="
    echo "检查时间: $timestamp"
    echo "服务器: $hostname"
    echo "运行时间: $uptime"
    echo "-----------------------------------------"
    
    # 运行所有检查
    local issues=0
    local warnings=0
    
    echo "1. CPU检查:"
    if ! check_cpu; then
        ((issues++))
    fi
    
    echo ""
    echo "2. 内存检查:"
    if ! check_memory; then
        ((issues++))
    fi
    
    echo ""
    echo "3. 磁盘检查:"
    if ! check_disk; then
        ((issues++))
    fi
    
    echo ""
    echo "4. 网络检查:"
    local network_result=$(check_network)
    if [ $? -eq 1 ]; then
        ((issues++))
    elif [ $? -eq 2 ]; then
        ((warnings++))
    fi
    
    echo ""
    echo "5. 进程检查:"
    if ! check_processes; then
        ((issues++))
    fi
    
    echo "-----------------------------------------"
    
    if [ $issues -eq 0 ] && [ $warnings -eq 0 ]; then
        echo "🎉 所有检查通过！系统状态健康。"
        log "INFO" "所有系统检查通过"
    elif [ $issues -eq 0 ] && [ $warnings -gt 0 ]; then
        echo "⚠️  系统状态正常，但有 $warnings 个警告"
        log "WARNING" "系统检查完成，有 $warnings 个警告"
    else
        echo "❌ 发现 $issues 个问题，$warnings 个警告"
        log "ERROR" "系统检查完成，发现 $issues 个问题，$warnings 个警告"
    fi
    
    echo "========================================="
    echo "详细日志: $LOG_FILE"
    
    # 返回状态码
    if [ $issues -gt 0 ]; then
        return 1
    else
        return 0
    fi
}

# 主函数
main() {
    echo "🦞 龙龙监控 - 系统健康检查开始..."
    echo ""
    
    generate_report
    
    local exit_code=$?
    echo ""
    echo "检查完成！"
    
    exit $exit_code
}

# 执行主函数
main "$@"