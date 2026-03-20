# 免费网页搜索技能

## 描述
使用免费API进行网页搜索，无需付费API密钥。支持DuckDuckGo、SearXNG、Wikipedia等免费搜索源。

## 激活时机
当用户需要：
- 搜索最新技能、工具、技术
- 查找技术文档
- 搜索开源项目
- 日常信息查询

## 支持的搜索源

### 1. DuckDuckGo Instant Answer
- **完全免费**，无需API密钥
- **优点**：简单快速，直接HTTP请求
- **限制**：结果相对简单，不适合复杂搜索
- **示例**：`curl "https://api.duckduckgo.com/?q=openclaw&format=json"`

### 2. SearXNG (公共实例)
- **完全免费**，开源搜索引擎
- **优点**：聚合多个搜索引擎，保护隐私
- **公共实例**：
  - `https://searx.be`
  - `https://search.disroot.org`
  - `https://searx.nixnet.services`

### 3. Wikipedia API
- **完全免费**，丰富的技术内容
- **优点**：权威的技术文档和参考资料
- **适合**：搜索技术概念、开源项目、技能文档

### 4. GitHub REST API
- **免费** (有速率限制)
- **优点**：直接搜索GitHub上的开源技能
- **适合**：搜索OpenClaw技能、扩展、插件

## 使用方法

### 基本搜索
```bash
# 使用DuckDuckGo搜索
./scripts/search-ddgo.sh "OpenClaw skills"

# 使用SearXNG搜索
./scripts/search-searxng.sh "服务器监控技能"

# 使用Wikipedia搜索
./scripts/search-wiki.sh "监控系统"
```

### 技能专用搜索
```bash
# 搜索OpenClaw相关技能
./scripts/skill-search.sh "监控 报警 日志"

# 搜索服务器相关工具
./scripts/server-tools-search.sh "监控 备份 安全"
```

## 搜索脚本示例

### DuckDuckGo搜索脚本
```bash
#!/bin/bash
QUERY="$1"
curl -s "https://api.duckduckgo.com/?q=${QUERY}&format=json" | \
  jq -r '.Abstract, .RelatedTopics[].Text, .Results[].FirstURL' | \
  head -20
```

### SearXNG搜索脚本
```bash
#!/bin/bash
QUERY="$1"
INSTANCE="https://searx.be"
curl -s "${INSTANCE}/search?q=${QUERY}&format=json" | \
  jq -r '.results[] | "\(.title)\n\(.url)\n\(.content)\n"' | \
  head -30
```

## 配置

编辑 `config/search-sources.json`：
```json
{
  "primary_source": "searxng",
  "fallback_source": "duckduckgo",
  "searxng_instances": [
    "https://searx.be",
    "https://search.disroot.org",
    "https://searx.nixnet.services"
  ],
  "rate_limits": {
    "duckduckgo": "无限制",
    "searxng": "每分钟10次",
    "wikipedia": "每秒2次"
  }
}
```

## 集成到监控技能

可以将此搜索技能与监控技能结合：

1. **自动搜索最新监控工具**
2. **查找安全漏洞信息**
3. **搜索故障排除方案**
4. **发现新的监控技术**

## 最佳实践

### 搜索策略
1. **分级搜索**：先尝试DuckDuckGo，失败则用SearXNG
2. **缓存结果**：避免重复搜索相同内容
3. **结果过滤**：过滤低质量或无关结果
4. **隐私保护**：使用SearXNG保护搜索隐私

### 错误处理
```bash
# 检查网络连接
if ! ping -c 1 8.8.8.8 &>/dev/null; then
    echo "网络连接失败"
    exit 1
fi

# 检查依赖工具
for cmd in curl jq; do
    if ! command -v $cmd &>/dev/null; then
        echo "缺少依赖: $cmd"
        exit 1
    fi
done
```

## 扩展功能

### 1. 添加新的搜索源
1. 在 `scripts/` 目录添加新脚本
2. 在配置文件中注册新源
3. 更新搜索调度逻辑

### 2. 结果后处理
- 提取关键信息
- 格式化输出
- 生成摘要
- 去重和排序

### 3. 定时搜索任务
```bash
# 每天搜索最新监控技能
0 9 * * * /path/to/skills/free-web-search/scripts/daily-skill-search.sh
```

---

**创建者**：龙龙 🦞  
**创建时间**：2026-03-19  
**特点**：完全免费，无需API密钥，保护隐私