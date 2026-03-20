#!/bin/bash

# 简单的SearXNG搜索脚本
# 使用可靠的实例进行搜索

set -e

# 可靠的SearXNG实例列表
INSTANCES=(
    "https://search.us.projectsegfau.lt"
    "https://searx.work"
    "https://searx.run"
    "https://searx.info"
)

# 搜索查询
QUERY="${1:-OpenClaw}"
ENCODED_QUERY=$(echo "$QUERY" | jq -sRr @uri)

echo "🦞 使用SearXNG搜索: $QUERY"
echo ""

# 尝试每个实例
for instance in "${INSTANCES[@]}"; do
    echo "尝试实例: $instance"
    
    # 尝试搜索
    result=$(curl -s -A "Mozilla/5.0" --max-time 15 \
        "${instance}/search?q=${ENCODED_QUERY}&format=json" 2>/dev/null || true)
    
    # 检查是否有有效结果
    if echo "$result" | grep -q '"results"' && [ -n "$result" ]; then
        echo "✅ 实例可用！获取结果中..."
        echo ""
        
        # 解析并显示结果
        echo "📊 搜索结果:"
        echo "================"
        
        # 提取前5个结果
        count=0
        echo "$result" | jq -r '.results[0:5] | .[] | "\($count+1). \(.title)\n   链接: \(.url)\n   摘要: \(.content)\n"' | \
            while IFS= read -r line; do
                if echo "$line" | grep -q "^[0-9]"; then
                    echo -e "\033[1;34m$line\033[0m"
                elif echo "$line" | grep -q "链接:"; then
                    echo -e "\033[0;33m$line\033[0m"
                else
                    echo "$line"
                fi
                ((count++))
            done
        
        echo ""
        echo "🔍 搜索建议:"
        echo "$result" | jq -r '.suggestions[]?' 2>/dev/null | head -5 | while read suggestion; do
            echo "  • $suggestion"
        done
        
        # 显示搜索信息
        echo ""
        echo "📈 搜索统计:"
        echo "  使用的实例: $instance"
        echo "  结果数量: $(echo "$result" | jq '.results | length' 2>/dev/null || echo "未知")"
        
        exit 0
    else
        echo "❌ 实例不可用或超时"
        echo ""
        sleep 1
    fi
done

echo "⚠️  所有SearXNG实例都不可用，尝试备用方案..."
echo ""

# 备用方案：使用DuckDuckGo
echo "🦆 使用DuckDuckGo作为备用..."
ddg_result=$(curl -s "https://api.duckduckgo.com/?q=${ENCODED_QUERY}&format=json" 2>/dev/null || true)

if [ -n "$ddg_result" ]; then
    echo "📊 DuckDuckGo结果:"
    echo "================"
    
    # 显示摘要
    abstract=$(echo "$ddg_result" | jq -r '.Abstract' 2>/dev/null | grep -v '^null$')
    if [ -n "$abstract" ]; then
        echo "📖 摘要:"
        echo "$abstract"
        echo ""
    fi
    
    # 显示相关主题
    echo "🔗 相关主题:"
    echo "$ddg_result" | jq -r '.RelatedTopics[]?.Text?' 2>/dev/null | grep -v '^null$' | head -5 | while read topic; do
        echo "  • $topic"
    done
    
    # 显示外部链接
    echo ""
    echo "🌐 外部链接:"
    echo "$ddg_result" | jq -r '.Results[]?.FirstURL?' 2>/dev/null | grep -v '^null$' | head -3 | while read url; do
        echo "  • $url"
    done
else
    echo "❌ 所有搜索方法都失败了"
    echo ""
    echo "💡 建议:"
    echo "  1. 检查网络连接"
    echo "  2. 稍后重试"
    echo "  3. 尝试其他搜索词"
fi