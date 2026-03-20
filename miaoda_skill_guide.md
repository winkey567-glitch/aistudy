# 🚀 Miaoda App Builder Skill 使用指南

## 📋 技能信息
- **名称**: miaoda-app-builder
- **版本**: 1.0.10
- **安装位置**: `~/.openclaw/skills/miaoda-app-builder/`
- **API Key**: 已配置 (sk_o4s5488v_igfcvjugw0lpj1gfo4jpdo7pyy0nayif)

## 🎯 功能概述
通过秒哒(Miaoda)平台，使用自然语言指令创建和部署：
- 🌐 网站和网页
- 📱 Web应用程序
- 📊 数据仪表板
- 🏢 SaaS产品
- 🛠️ 内部工具
- 🎮 浏览器游戏
- 📝 管理面板

## 🔧 安装状态
✅ Skill文件已安装
✅ API Key已配置
✅ Python依赖已满足
✅ 脚本可执行

## 🚀 快速开始

### 1. 列出已有应用
```bash
cd ~/.openclaw/skills/miaoda-app-builder
python scripts/miaoda_api.py list-apps
```

### 2. 创建新应用
```bash
# 创建待办事项应用
python scripts/miaoda_api.py chat --text "创建一个待办事项管理应用"

# 创建博客网站
python scripts/miaoda_api.py chat --text "创建一个个人博客网站"

# 创建数据仪表板
python scripts/miaoda_api.py chat --text "创建一个销售数据仪表板"
```

### 3. 完整工作流程
```bash
# 1. 创建应用
RESPONSE=$(python scripts/miaoda_api.py chat --text "创建一个简单的计数器应用")
APP_ID=$(echo "$RESPONSE" | head -1 | jq -r '.appId')
CONTEXT_ID=$(echo "$RESPONSE" | head -1 | jq -r '.conversationId')

# 2. 生成应用
python scripts/miaoda_api.py generate-app --app-id $APP_ID --context-id $CONTEXT_ID

# 3. 发布应用
python scripts/miaoda_api.py publish --app-id $APP_ID --wait

# 4. 获取部署URL
echo "应用已部署: https://$APP_ID.appmiaoda.com"
```

## 📁 文件结构
```
miaoda-app-builder/
├── SKILL.md          # 技能文档
├── _meta.json        # 元数据
├── .env              # 环境变量 (API Key)
└── scripts/
    └── miaoda_api.py # Python API客户端
```

## 🔑 API Key管理
API Key已保存在以下位置：
1. 环境变量: `MIAODA_API_KEY`
2. 文件: `~/.openclaw/skills/miaoda-app-builder/.env`

## ⚠️ 注意事项
1. **只生成一次**: 应用生成后，使用`chat`命令修改，不要再次调用`generate-app`
2. **保存ID**: 创建应用后保存`appId`和`contextId`用于后续操作
3. **发布后分享**: 只有发布后的应用才能通过生产URL分享
4. **编辑器URL保密**: 项目编辑器URL (`https://www.miaoda.cn/projects/<app_id>`) 不要分享

## 🛠️ 故障排除

### 常见问题
1. **API Key无效**: 检查`.env`文件和环境变量
2. **网络连接**: 确保可以访问`https://api.miaoda.cn`
3. **Python依赖**: 确保已安装`requests`库

### 测试连接
```bash
cd ~/.openclaw/skills/miaoda-app-builder
python scripts/miaoda_api.py list-apps
```

## 🎯 使用场景

### 适合使用此技能：
- 快速创建MVP产品
- 构建内部管理工具
- 制作展示页面
- 开发简单Web应用
- 创建数据可视化仪表板

### 不适合使用此技能：
- 复杂企业级系统
- 高性能计算应用
- 需要深度定制的项目
- 移动原生应用

## 📞 技术支持
- 秒哒官网: https://www.miaoda.cn
- API文档: 参考SKILL.md
- 问题反馈: 通过QQ联系龙龙

---
**安装时间**: 2026-03-18 22:32  
**安装状态**: ✅ 完成  
**测试状态**: 🔄 待测试  
**维护者**: 🦞 龙龙
