#!/bin/bash

# OpenClaw技能搜索脚本
# 使用免费API搜索最新OpenClaw技能

set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 搜索查询
QUERY="${1:-OpenClaw skills}"
ENCODED_QUERY=$(echo "$QUERY" | sed 's/ /+/g')

# 日志文件
LOG_DIR="$(dirname "$0")/../logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/search-$(date +%Y%m%d-%H%M%S).log"

log() {
    local message="$1"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message" | tee -a "$LOG_FILE"
}

# 检查依赖
check_dependencies() {
    for cmd in curl jq; do
        if ! command -v "$cmd" &>/dev/null; then
            echo "错误: 缺少依赖命令 '$cmd'"
            echo "请安装: apt-get install $cmd 或 yum install $cmd"
            exit 1
        fi
    done
}

# 检查网络
check_network() {
    if ! ping -c 1 -W 2 8.8.8.8 &>/dev/null; then
        echo "错误: 网络连接失败"
        exit 1
    fi
}

# DuckDuckGo搜索
search_duckduckgo() {
    local query="$1"
    log "使用DuckDuckGo搜索: $query"
    
    local url="https://api.duckduckgo.com/?q=${query}&format=json&pretty=1"
    local result=$(curl -s -A "Mozilla/5.0" "$url")
    
    # 提取摘要
    local abstract=$(echo "$result" | jq -r '.Abstract' | grep -v '^null$')
    if [ -n "$abstract" ] && [ "$abstract" != "" ]; then
        echo -e "${GREEN}📖 摘要:${NC}"
        echo "$abstract"
        echo ""
    fi
    
    # 提取相关主题
    echo -e "${BLUE}🔗 相关主题:${NC}"
    echo "$result" | jq -r '.RelatedTopics[] | select(.Text != null) | .Text' | \
        grep -i -E "(skill|监控|服务器|安全|日志|openclaw|claw)" | \
        head -10 | while read line; do
        echo "  • $line"
    done
    
    # 提取结果链接
    echo ""
    echo -e "${YELLOW}🌐 相关链接:${NC}"
    echo "$result" | jq -r '.Results[] | select(.FirstURL != null) | "  • \(.FirstURL)"' | \
        head -5
}

# SearXNG搜索
search_searxng() {
    local query="$1"
    local instance="https://searx.be"
    
    log "使用SearXNG搜索: $query (实例: $instance)"
    
    local url="${instance}/search?q=${query}&format=json"
    local result=$(curl -s -A "Mozilla/5.0" "$url")
    
    echo -e "${GREEN}🔍 搜索结果:${NC}"
    echo ""
    
    # 解析并显示结果
    echo "$result" | jq -r '.results[0:10] | .[] | "📌 \(.title)\n🔗 \(.url)\n📝 \(.content)\n"' | \
        while IFS= read -r line; do
        if echo "$line" | grep -q "^📌"; then
            echo -e "${BLUE}$line${NC}"
        elif echo "$line" | grep -q "^🔗"; then
            echo -e "${YELLOW}$line${NC}"
        else
            echo "$line"
        fi
    done
}

# GitHub搜索（通过SearXNG）
search_github_skills() {
    log "搜索GitHub上的OpenClaw技能"
    
    local query="OpenClaw skill site:github.com"
    local instance="https://searx.be"
    local url="${instance}/search?q=${query}&format=json"
    
    local result=$(curl -s -A "Mozilla/5.0" "$url")
    
    echo -e "${GREEN}🐙 GitHub上的OpenClaw技能:${NC}"
    echo ""
    
    echo "$result" | jq -r '.results[] | select(.url | contains("github.com")) | "📦 \(.title)\n🔗 \(.url)\n"' | \
        head -5 | while IFS= read -r line; do
        if echo "$line" | grep -q "^📦"; then
            echo -e "${BLUE}$line${NC}"
        else
            echo -e "${YELLOW}$line${NC}"
        fi
    done
}

# 搜索监控相关技能
search_monitoring_skills() {
    local keywords=("服务器监控" "系统监控" "日志分析" "安全监控" "报警系统")
    
    echo -e "${GREEN}🦞 监控相关技能搜索:${NC}"
    echo ""
    
    for keyword in "${keywords[@]}"; do
        echo -e "${BLUE}搜索: $keyword${NC}"
        local instance="https://searx.be"
        local url="${instance}/search?q=${keyword}+OpenClaw+skill&format=json"
        
        local result=$(curl -s -A "Mozilla/5.0" "$url" 2>/dev/null || true)
        
        if [ -n "$result" ] && [ "$result" != "null" ]; then
            echo "$result" | jq -r '.results[0] | "  📌 \(.title)\n  🔗 \(.url)\n"' 2>/dev/null || echo "  暂无结果"
        else
            echo "  暂无结果"
        fi
        echo ""
        sleep 1  # 避免请求过快
    done
}

# 主搜索函数
main_search() {
    local query="$1"
    
    echo -e "${GREEN}🦞 龙龙技能搜索开始...${NC}"
    echo "搜索词: $query"
    echo "时间: $(date '+%Y-%m-%d %H:%M:%S')"
    echo ""
    
    # 尝试多种搜索源
    echo -e "${BLUE}1. 使用DuckDuckGo搜索...${NC}"
    search_duckduckgo "$query"
    
    echo ""
    echo -e "${BLUE}2. 使用SearXNG搜索...${NC}"
    search_searxng "$query"
    
    echo ""
    echo -e "${BLUE}3. 搜索GitHub上的技能...${NC}"
    search_github_skills
    
    echo ""
    echo -e "${BLUE}4. 监控相关技能...${NC}"
    search_monitoring_skills
    
    echo ""
    echo -e "${GREEN}✅ 搜索完成！${NC}"
    echo "详细日志: $LOG_FILE"
}

# 使用说明
usage() {
    echo "用法: $0 [搜索词]"
    echo ""
    echo "示例:"
    echo "  $0 \"OpenClaw 监控技能\""
    echo "  $0 \"服务器安全监控\""
    echo "  $0 \"日志分析工具\""
    echo ""
    echo "默认搜索: OpenClaw skills"
}

# 主函数
main() {
    check_dependencies
    check_network
    
    if [ $# -eq 0 ]; then
        echo "使用默认搜索词: OpenClaw skills"
        main_search "OpenClaw skills"
    else
        main_search "$*"
    fi
}

# 执行主函数
main "$@"