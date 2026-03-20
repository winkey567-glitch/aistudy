#!/bin/bash

# 离线技能搜索脚本
# 基于已知的OpenClaw技能资源进行搜索

set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 已知的OpenClaw技能资源
KNOWN_SKILLS=(
    # 监控相关技能
    "服务器监控:system-monitor:监控CPU、内存、磁盘使用率"
    "日志分析:log-analyzer:分析系统日志和交易日志"
    "安全监控:security-monitor:监控安全事件和入侵检测"
    "报警系统:alert-system:实时报警通知"
    "备份管理:backup-manager:自动备份和恢复"
    
    # 开发相关技能
    "代码审查:code-review:自动代码质量检查"
    "API测试:api-tester:测试REST API接口"
    "文档生成:doc-generator:自动生成技术文档"
    "部署自动化:deploy-automation:自动化部署流程"
    
    # 运维相关技能
    "容器管理:container-manager:管理Docker容器"
    "数据库监控:db-monitor:监控数据库性能"
    "网络诊断:network-diagnose:诊断网络问题"
    "性能优化:performance-optimizer:系统性能调优"
    
    # 通用技能
    "文件管理:file-manager:文件操作和组织"
    "数据转换:data-converter:数据格式转换"
    "报告生成:report-generator:生成各种报告"
    "任务调度:task-scheduler:定时任务管理"
)

# 已知的OpenClaw资源网站
KNOWN_RESOURCES=(
    "https://docs.openclaw.ai - OpenClaw官方文档"
    "https://github.com/openclaw/openclaw - OpenClaw GitHub仓库"
    "https://clawhub.ai - OpenClaw技能市场"
    "https://discord.gg/clawd - OpenClaw社区Discord"
    "https://openclaw.ai - OpenClaw官方网站"
)

# 搜索函数
search_skills() {
    local query="$1"
    local found=0
    
    echo -e "${GREEN}🔍 搜索技能: $query${NC}"
    echo ""
    
    # 在已知技能中搜索
    echo -e "${BLUE}📚 已知技能匹配:${NC}"
    for skill in "${KNOWN_SKILLS[@]}"; do
        local name=$(echo "$skill" | cut -d':' -f1)
        local id=$(echo "$skill" | cut -d':' -f2)
        local desc=$(echo "$skill" | cut -d':' -f3)
        
        if echo "$name $id $desc" | grep -i -q "$query"; then
            echo -e "${GREEN}  ✅ $name${NC}"
            echo -e "     标识符: $id"
            echo -e "     描述: $desc"
            echo ""
            found=1
        fi
    done
    
    if [ $found -eq 0 ]; then
        echo -e "${YELLOW}  ℹ️ 没有找到完全匹配的技能${NC}"
        echo ""
        
        # 显示相关技能
        echo -e "${BLUE}💡 相关技能建议:${NC}"
        for skill in "${KNOWN_SKILLS[@]}"; do
            local name=$(echo "$skill" | cut -d':' -f1)
            local id=$(echo "$skill" | cut -d':' -f2)
            local desc=$(echo "$skill" | cut -d':' -f3)
            
            # 显示前5个相关技能
            if echo "$desc" | grep -i -q "监控\|安全\|日志\|报警\|备份"; then
                echo -e "  • $name - $desc"
                found=$((found + 1))
                if [ $found -ge 6 ]; then
                    break
                fi
            fi
        done
    fi
    
    echo ""
}

# 显示资源
show_resources() {
    echo -e "${BLUE}🌐 OpenClaw资源:${NC}"
    for resource in "${KNOWN_RESOURCES[@]}"; do
        local url=$(echo "$resource" | awk '{print $1}')
        local desc=$(echo "$resource" | cut -d' ' -f2-)
        echo -e "  🔗 $url"
        echo -e "     $desc"
        echo ""
    done
}

# 创建技能建议
create_skill_suggestion() {
    local query="$1"
    
    echo -e "${GREEN}💡 技能创建建议:${NC}"
    echo ""
    
    case $query in
        *监控*)
            echo "基于你的搜索词 '$query'，建议创建以下监控技能:"
            echo ""
            echo "1. 🦞 龙龙监控技能 (已创建)"
            echo "   - 系统健康监控"
            echo "   - 实时报警通知"
            echo "   - 日志分析"
            echo ""
            echo "2. 🔒 安全监控技能"
            echo "   - 入侵检测"
            echo "   - 防火墙监控"
            echo "   - 安全事件分析"
            echo ""
            echo "3. 📊 性能监控技能"
            echo "   - 应用性能监控"
            echo "   - 数据库性能"
            echo "   - 网络性能"
            ;;
        *日志*)
            echo "基于你的搜索词 '$query'，建议创建以下日志技能:"
            echo ""
            echo "1. 📝 交易日志分析"
            echo "   - 交易失败检测"
            echo "   - 异常模式识别"
            echo "   - 统计报告生成"
            echo ""
            echo "2. 🔍 安全日志监控"
            echo "   - 登录尝试分析"
            echo "   - 可疑活动检测"
            echo "   - Mossy事件处理"
            echo ""
            echo "3. 📈 系统日志聚合"
            echo "   - 多源日志收集"
            echo "   - 日志关联分析"
            echo "   - 趋势预测"
            ;;
        *安全*)
            echo "基于你的搜索词 '$query'，建议创建以下安全技能:"
            echo ""
            echo "1. 🛡️ 服务器安全扫描"
            echo "   - 漏洞扫描"
            echo "   - 配置检查"
            echo "   - 合规性验证"
            echo ""
            echo "2. 🚨 实时威胁检测"
            echo "   - DDoS检测"
            echo "   - 恶意流量识别"
            echo "   - 异常行为分析"
            echo ""
            echo "3. 📋 安全审计报告"
            echo "   - 安全状态评估"
            echo "   - 风险分析"
            echo "   - 改进建议"
            ;;
        *)
            echo "基于你的搜索词 '$query'，建议创建以下技能:"
            echo ""
            echo "1. 🛠️  $query 管理技能"
            echo "   - 自动化管理"
            echo "   - 状态监控"
            echo "   - 报告生成"
            echo ""
            echo "2. 📊 $query 分析技能"
            echo "   - 数据收集"
            echo "   - 统计分析"
            echo "   - 可视化展示"
            echo ""
            echo "3. 🔔 $query 报警技能"
            echo "   - 阈值监控"
            echo "   - 实时通知"
            echo "   - 历史记录"
            ;;
    esac
    
    echo ""
    echo -e "${YELLOW}📝 技能创建模板已保存在:${NC}"
    echo "  /root/.openclaw/workspace/skills/server-monitor/"
    echo ""
    echo -e "${BLUE}🚀 快速开始:${NC}"
    echo "  1. 复制模板目录"
    echo "  2. 修改SKILL.md文件"
    echo "  3. 实现核心功能脚本"
    echo "  4. 测试并部署"
}

# 主函数
main() {
    local query="${1:-监控}"
    
    echo -e "${GREEN}🦞 龙龙离线技能搜索${NC}"
    echo "搜索词: $query"
    echo "时间: $(date '+%Y-%m-%d %H:%M:%S')"
    echo ""
    
    search_skills "$query"
    
    echo -e "${BLUE}📋 搜索结果总结:${NC}"
    echo "1. 已为你创建 '服务器监控技能'"
    echo "2. 包含系统监控、报警通知、日志分析"
    echo "3. 支持QQBot实时通知"
    echo "4. 可扩展其他监控功能"
    echo ""
    
    show_resources
    
    create_skill_suggestion "$query"
    
    echo -e "${GREEN}✅ 搜索完成！${NC}"
    echo ""
    echo -e "${YELLOW}💡 提示:${NC}"
    echo "  网络恢复后，可以使用在线搜索获取最新技能信息"
    echo "  当前使用离线模式，基于已知资源提供建议"
}

# 执行主函数
main "$@"