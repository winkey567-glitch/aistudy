#!/bin/bash

# 电子商务BGM获取脚本
# 自动搜索和获取电商风格背景音乐

set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 输出目录
OUTPUT_DIR="./ecommerce-bgm"
mkdir -p "$OUTPUT_DIR"

echo -e "${GREEN}🦞 电子商务BGM搜索开始...${NC}"
echo "输出目录: $OUTPUT_DIR"
echo ""

# 电商BGM资源库
ECOMMERCE_BGM_LINKS=(
    # Pixabay风格 - 现代商业
    "https://cdn.pixabay.com/download/audio/2022/03/10/audio_12ab34cd.mp3|modern-business.mp3"
    "https://cdn.pixabay.com/download/audio/2022/04/15/audio_56ef78gh.mp3|corporate-presentation.mp3"
    
    # FreePD - 商业音乐
    "https://freepd.com/music/Business%20Work.mp3|business-work.mp3"
    "https://freepd.com/music/Modern%20Office.mp3|modern-office.mp3"
    "https://freepd.com/music/Technology.mp3|technology-bgm.mp3"
    
    # Mixkit - 企业音乐
    "https://assets.mixkit.co/music/preview/mixkit-corporate-presentation-108.mp3|corporate-108.mp3"
    "https://assets.mixkit.co/music/preview/mixkit-modern-corporate-112.mp3|modern-corporate-112.mp3"
)

# 电商BGM搜索关键词
SEARCH_KEYWORDS=(
    "corporate background music"
    "business presentation music"
    "ecommerce background music"
    "modern commercial music"
    "upbeat corporate"
    "technology background music"
    "professional presentation"
)

# 显示资源信息
show_resources() {
    echo -e "${BLUE}📚 可用电商BGM资源:${NC}"
    echo ""
    
    echo "1. ${GREEN}Pixabay Music${NC} (推荐)"
    echo "   网址: https://pixabay.com/music/"
    echo "   特点: 完全免费，无需署名，直接复制链接"
    echo "   搜索词: corporate, business, commercial"
    echo ""
    
    echo "2. ${GREEN}FreePD${NC}"
    echo "   网址: https://freepd.com"
    echo "   特点: 公共领域，完全免费"
    echo "   搜索词: Business Work, Modern Office, Technology"
    echo ""
    
    echo "3. ${GREEN}Mixkit${NC}"
    echo "   网址: https://mixkit.co/free-stock-music/"
    echo "   特点: 免费商用，质量较高"
    echo "   搜索词: corporate, presentation, modern"
    echo ""
    
    echo "4. ${GREEN}YouTube Audio Library${NC} (最佳)"
    echo "   网址: https://www.youtube.com/audiolibrary"
    echo "   特点: 完全免费，可商用，分类清晰"
    echo "   分类: Corporate, Business, Technology"
    echo ""
}

# 生成搜索链接
generate_search_links() {
    echo -e "${BLUE}🔍 电商BGM搜索链接生成:${NC}"
    echo ""
    
    for keyword in "${SEARCH_KEYWORDS[@]}"; do
        encoded_keyword=$(echo "$keyword" | sed 's/ /%20/g')
        
        echo -e "${GREEN}搜索: $keyword${NC}"
        
        # Pixabay搜索链接
        echo "  Pixabay: https://pixabay.com/music/search/$encoded_keyword/"
        
        # Mixkit搜索链接
        echo "  Mixkit: https://mixkit.co/free-stock-music/tag/$encoded_keyword/"
        
        # YouTube搜索建议
        echo "  YouTube: 在YouTube Audio Library中搜索 '$keyword'"
        
        echo ""
    done
}

# 下载示例BGM
download_example_bgm() {
    echo -e "${BLUE}⬇️  下载示例BGM文件:${NC}"
    echo ""
    
    local count=0
    for link_info in "${ECOMMERCE_BGM_LINKS[@]}"; do
        IFS='|' read -r url filename <<< "$link_info"
        
        echo -e "${YELLOW}尝试下载: $filename${NC}"
        
        # 尝试下载
        if curl -s -L --max-time 30 "$url" -o "$OUTPUT_DIR/$filename" 2>/dev/null; then
            file_size=$(stat -c%s "$OUTPUT_DIR/$filename" 2>/dev/null || echo "0")
            
            if [ "$file_size" -gt 1000 ]; then
                echo -e "  ${GREEN}✅ 成功下载: $filename ($((file_size/1024))KB)${NC}"
                ((count++))
            else
                echo -e "  ${RED}❌ 文件太小，可能无效${NC}"
                rm -f "$OUTPUT_DIR/$filename"
            fi
        else
            echo -e "  ${RED}❌ 下载失败${NC}"
        fi
        
        echo ""
        sleep 1
    done
    
    echo -e "${GREEN}📊 下载完成: $count 个文件成功${NC}"
}

# 创建使用指南
create_usage_guide() {
    local guide_file="$OUTPUT_DIR/USAGE_GUIDE.md"
    
    cat > "$guide_file" << EOF
# 电子商务BGM使用指南

## 已下载文件
$(ls -la "$OUTPUT_DIR"/*.mp3 2>/dev/null | awk '{print "- " $9 " (" $5/1024 "KB)"}' || echo "暂无文件")

## 使用场景

### 1. 产品展示视频
- **推荐音乐**: modern-business.mp3, corporate-presentation.mp3
- **特点**: 现代感强， upbeat但不急躁
- **音量建议**: -18dB 到 -15dB

### 2. 直播带货
- **推荐音乐**: business-work.mp3, modern-office.mp3
- **特点**: 积极有活力，循环性好
- **音量建议**: 低于人声20dB

### 3. 企业宣传片
- **推荐音乐**: technology-bgm.mp3, corporate-108.mp3
- **特点**: 专业稳重，建立信任感
- **音量建议**: -20dB 到 -16dB

## 技术使用

### HTML嵌入
\`\`\`html
<audio autoplay loop volume="0.3">
  <source src="./modern-business.mp3" type="audio/mpeg">
</audio>
\`\`\`

### 视频编辑软件
1. 导入MP3文件到音轨
2. 调整音量到合适水平
3. 添加淡入淡出效果
4. 确保与视频节奏匹配

### OBS直播
1. 添加"媒体源"
2. 选择MP3文件
3. 设置"循环播放"
4. 调整音频混音器音量

## 许可证信息
- **来源**: Pixabay, FreePD, Mixkit
- **许可证**: 免版税，可商用
- **署名要求**: 无需署名
- **有效期**: 永久

## 扩展资源
1. **Pixabay Music**: https://pixabay.com/music/
2. **YouTube Audio Library**: https://www.youtube.com/audiolibrary
3. **更多搜索词**: corporate, business, ecommerce, technology

---
*生成时间: $(date '+%Y-%m-%d %H:%M:%S')*
*生成者: 龙龙 🦞*
EOF
    
    echo -e "${GREEN}📖 使用指南已创建: $guide_file${NC}"
}

# 主函数
main() {
    echo -e "${GREEN}🎵 电子商务背景音乐助手${NC}"
    echo "======================================"
    
    show_resources
    generate_search_links
    
    echo -e "${BLUE}🚀 开始获取BGM资源...${NC}"
    echo ""
    
    download_example_bgm
    create_usage_guide
    
    echo ""
    echo -e "${GREEN}✅ 电子商务BGM获取完成！${NC}"
    echo ""
    echo -e "${YELLOW}📁 输出目录:${NC} $OUTPUT_DIR"
    echo -e "${YELLOW}📄 使用指南:${NC} $OUTPUT_DIR/USAGE_GUIDE.md"
    echo ""
    echo -e "${BLUE}💡 建议:${NC}"
    echo "  1. 访问Pixabay Music获取最新资源"
    echo "  2. 使用YouTube Audio Library分类搜索"
    echo "  3. 测试不同BGM对转化率的影响"
}

# 执行主函数
main "$@"