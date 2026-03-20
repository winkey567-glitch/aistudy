#!/bin/bash

# 报警通知脚本
# 通过QQBot发送监控报警

set -e

# 配置文件路径
CONFIG_DIR="$(dirname "$0")/../config"
THRESHOLDS_FILE="$CONFIG_DIR/thresholds.json"

# 加载配置
if [ -f "$THRESHOLDS_FILE" ]; then
    QQ_TARGET=$(jq -r '.alert_channels.qqbot // "DE4036BA7F58589DD7140F437D3159A5"' "$THRESHOLDS_FILE")
else
    QQ_TARGET="DE4036BA7F58589DD7140F437D3159A5"
fi

# 报警级别
LEVEL_INFO="INFO"
LEVEL_WARNING="WARNING"
LEVEL_CRITICAL="CRITICAL"

# 发送QQ消息函数
send_qq_message() {
    local level=$1
    local title=$2
    local message=$3
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    
    # 根据级别选择emoji
    case $level in
        "$LEVEL_INFO")
            local emoji="ℹ️"
            ;;
        "$LEVEL_WARNING")
            local emoji="⚠️"
            ;;
        "$LEVEL_CRITICAL")
            local emoji="🚨"
            ;;
        *)
            local emoji="📢"
            ;;
    esac
    
    # 构建消息内容
    local full_message="$emoji 【$level】$title\n\n$message\n\n⏰ 时间: $timestamp\n🦞 监控员: 龙龙"
    
    # 这里需要调用OpenClaw的message工具发送QQ消息
    # 实际使用时需要替换为正确的OpenClaw命令
    echo "发送QQ消息到: $QQ_TARGET"
    echo "消息内容:"
    echo "----------------------------------------"
    echo "$full_message"
    echo "----------------------------------------"
    
    # 模拟发送（实际使用时取消注释下面的代码）
    # openclaw message send --channel qqbot --to "$QQ_TARGET" --message "$full_message"
    
    # 记录发送日志
    local log_dir="$(dirname "$0")/../logs"
    mkdir -p "$log_dir"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Sent $level alert to $QQ_TARGET: $title" >> "$log_dir/alert-sent.log"
}

# 测试报警
send_test_alert() {
    echo "🦞 发送测试报警..."
    send_qq_message "$LEVEL_INFO" "测试报警" "这是一条测试报警消息，用于验证报警系统是否正常工作。\n如果收到此消息，说明报警系统配置正确。"
    echo "✅ 测试报警发送完成"
}

# 发送系统健康报警
send_system_alert() {
    local level=$1
    local metric=$2
    local value=$3
    local threshold=$4
    local details=$5
    
    local title="系统健康报警 - $metric"
    local message="🔍 指标: $metric\n📊 当前值: $value\n🚦 阈值: $threshold\n📝 详情: $details"
    
    send_qq_message "$level" "$title" "$message"
}

# 发送交易日志报警
send_transaction_alert() {
    local level=$1
    local issue=$2
    local count=$3
    local details=$4
    
    local title="交易日志报警 - $issue"
    local message="💳 问题类型: $issue\n🔢 数量: $count\n📝 详情: $details"
    
    send_qq_message "$level" "$title" "$message"
}

# 发送安全日志报警
send_security_alert() {
    local level=$1
    local event=$2
    local source=$3
    local details=$4
    
    local title="安全事件报警 - $event"
    local message="🔒 事件类型: $event\n📍 来源: $source\n📝 详情: $details"
    
    send_qq_message "$level" "$title" "$message"
}

# 发送每日报告
send_daily_report() {
    local date=$1
    local system_stats=$2
    local transaction_stats=$3
    local security_stats=$4
    
    local title="每日监控报告 - $date"
    local message="📈 系统状态:\n$system_stats\n\n💳 交易统计:\n$transaction_stats\n\n🔒 安全事件:\n$security_stats\n\n🦞 报告生成时间: $(date '+%Y-%m-%d %H:%M:%S')"
    
    send_qq_message "$LEVEL_INFO" "$title" "$message"
}

# 使用说明
usage() {
    echo "用法: $0 [选项]"
    echo ""
    echo "选项:"
    echo "  --test                   发送测试报警"
    echo "  --system <level> <metric> <value> <threshold> <details>"
    echo "                           发送系统健康报警"
    echo "  --transaction <level> <issue> <count> <details>"
    echo "                           发送交易日志报警"
    echo "  --security <level> <event> <source> <details>"
    echo "                           发送安全日志报警"
    echo "  --daily <date> <system> <transaction> <security>"
    echo "                           发送每日报告"
    echo ""
    echo "报警级别: INFO, WARNING, CRITICAL"
    echo ""
    echo "示例:"
    echo "  $0 --test"
    echo "  $0 --system WARNING CPU 85 80 'CPU使用率持续偏高'"
    echo "  $0 --transaction CRITICAL '失败交易' 15 '交易失败率超过10%'"
}

# 主函数
main() {
    if [ $# -eq 0 ]; then
        usage
        exit 1
    fi
    
    case $1 in
        --test)
            send_test_alert
            ;;
        --system)
            if [ $# -lt 6 ]; then
                echo "错误: --system 需要5个参数"
                usage
                exit 1
            fi
            send_system_alert "$2" "$3" "$4" "$5" "$6"
            ;;
        --transaction)
            if [ $# -lt 5 ]; then
                echo "错误: --transaction 需要4个参数"
                usage
                exit 1
            fi
            send_transaction_alert "$2" "$3" "$4" "$5"
            ;;
        --security)
            if [ $# -lt 5 ]; then
                echo "错误: --security 需要4个参数"
                usage
                exit 1
            fi
            send_security_alert "$2" "$3" "$4" "$5"
            ;;
        --daily)
            if [ $# -lt 5 ]; then
                echo "错误: --daily 需要4个参数"
                usage
                exit 1
            fi
            send_daily_report "$2" "$3" "$4" "$5"
            ;;
        *)
            echo "未知选项: $1"
            usage
            exit 1
            ;;
    esac
}

# 执行主函数
main "$@"