#!/bin/bash

# 三年级数学视觉卡片创建脚本
# 帮助孩子将抽象数学概念可视化

set -e

# 输出目录
OUTPUT_DIR="./visual-cards"
mkdir -p "$OUTPUT_DIR"

echo "🎨 创建三年级数学视觉学习卡片..."
echo "输出目录: $OUTPUT_DIR"
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 创建乘法视觉卡
create_multiplication_cards() {
    local dir="$OUTPUT_DIR/multiplication"
    mkdir -p "$dir"
    
    echo -e "${BLUE}创建乘法视觉卡片...${NC}"
    
    # 创建1-9乘法口诀卡
    for i in {1..9}; do
        for j in {1..9}; do
            local result=$((i * j))
            local card_file="$dir/${i}x${j}.md"
            
            cat > "$card_file" << EOF
# 乘法卡片：${i} × ${j} = ${result}

## 视觉表示

### 分组模型：
\`\`\`
${i}组，每组${j}个：

$(for ((k=1; k<=i; k++)); do
    echo -n "○"
    for ((l=1; l<j; l++)); do
        echo -n "○"
    done
    echo ""
done)
\`\`\`

### 阵列模型：
\`\`\`
${i}行 × ${j}列：

$(for ((k=1; k<=i; k++)); do
    echo -n "■"
    for ((l=1; l<j; l++)); do
        echo -n "■"
    done
    echo ""
done)
\`\`\`

## 数学解释

### 加法意义：
${i} × ${j} = ${j} + ${j} + ... (${i}次)

### 计算过程：
${i} × ${j} = ${result}

### 乘法口诀：
${i}${j}${result}

## 生活例子

### 例子1：分糖果
有${i}个小朋友，每人分${j}颗糖，一共需要 ${result} 颗糖。

### 例子2：排队
${i}排队伍，每排${j}个人，一共 ${result} 人。

### 例子3：购物
${i}个玩具，每个${j}元，一共 ${result} 元。

## 学习提示

### 记忆技巧：
1. 想象${i}组${j}个东西
2. 背诵口诀：${i}${j}${result}
3. 用手指计算：${i}个${j}

### 检查方法：
1. 用加法验证：${j}+${j}+... (${i}次)
2. 交换验证：${j} × ${i} 也应该等于 ${result}

## 练习

### 基础练习：
1. ${i} × ${j} = ?
2. ${j} × ${i} = ?
3. ${result} ÷ ${i} = ?
4. ${result} ÷ ${j} = ?

### 应用练习：
小明有${i}个盒子，每个盒子装${j}个苹果，一共有几个苹果？

---

**卡片编号**：M-${i}-${j}
**难度等级**：⭐
**掌握状态**：□ 未学 □ 学习中 ✅ 已掌握
**最后练习**：$(date '+%Y-%m-%d')
EOF
            
            # 创建简化版（适合带到学校）
            cat > "${dir}/${i}x${j}-simple.md" << EOF
# ${i}×${j}=${result}

图形：$(printf '○%.0s' $(seq 1 $j))
     $(if [ $i -gt 1 ]; then printf '（重复%d次）' $i; fi)

口诀：${i}${j}${result}

例子：${i}个${j} = ${result}
EOF
        done
    done
    
    echo -e "${GREEN}✅ 创建了81张乘法视觉卡片${NC}"
}

# 创建除法视觉卡
create_division_cards() {
    local dir="$OUTPUT_DIR/division"
    mkdir -p "$dir"
    
    echo -e "${BLUE}创建除法视觉卡片...${NC}"
    
    # 创建基础除法卡
    for total in {12..144}; do
        for divisor in {2..12}; do
            if [ $((total % divisor)) -eq 0 ]; then
                local quotient=$((total / divisor))
                local card_file="$dir/${total}÷${divisor}.md"
                
                cat > "$card_file" << EOF
# 除法卡片：${total} ÷ ${divisor} = ${quotient}

## 视觉表示

### 平均分配：
\`\`\`
${total}个物品，平均分给${divisor}个人：

$(echo -n "物品：")
for ((i=1; i<=total; i++)); do
    echo -n "●"
    if [ $((i % quotient)) -eq 0 ] && [ $i -ne $total ]; then
        echo -n " | "
    fi
done
echo ""

每人得到：$(printf '●%.0s' $(seq 1 $quotient))
\`\`\`

### 分组模型：
\`\`\`
${total} ÷ ${divisor} = ${quotient}

意味着：
${total}个物品，每${divisor}个一组，可以分成${quotient}组

或者：
${total}个物品，分成${divisor}组，每组${quotient}个
\`\`\`

## 数学解释

### 除法意义：
${total} ÷ ${divisor} = 每组${quotient}个

### 逆运算验证：
${quotient} × ${divisor} = ${total}

### 余数说明：
正好分完，没有剩余

## 生活例子

### 例子1：分糖果
有${total}颗糖，分给${divisor}个小朋友，每人 ${quotient} 颗。

### 例子2：分组活动
${total}个学生，每${divisor}人一组，可以分 ${quotient} 组。

### 例子3：购物计算
${total}元，买${divisor}个相同的东西，每个 ${quotient} 元。

## 学习提示

### 理解技巧：
1. 想象把${total}个东西分成${divisor}堆
2. 每堆应该一样多
3. 用乘法验证：${quotient} × ${divisor} = ${total}

### 计算方法：
1. 想：几 × ${divisor} = ${total}？
2. 答案：${quotient} × ${divisor} = ${total}
3. 所以：${total} ÷ ${divisor} = ${quotient}

## 练习

### 基础练习：
1. ${total} ÷ ${divisor} = ?
2. ${total} ÷ ${quotient} = ?
3. ${quotient} × ${divisor} = ?
4. ${divisor} × ${quotient} = ?

### 应用练习：
老师有${total}支铅笔，要平均分给${divisor}个学生，每人几支？

---

**卡片编号**：D-${total}-${divisor}
**难度等级**：⭐⭐
**掌握状态**：□ 未学 □ 学习中 ✅ 已掌握
**最后练习**：$(date '+%Y-%m-%d')
EOF
            fi
        done
    done
    
    echo -e "${GREEN}✅ 创建了除法视觉卡片${NC}"
}

# 创建应用题解题图
create_problem_solving_cards() {
    local dir="$OUTPUT_DIR/problem-solving"
    mkdir -p "$dir"
    
    echo -e "${BLUE}创建应用题解题图...${NC}"
    
    # 常见三年级应用题类型
    local problems=(
        "小明有24元，买3个相同的本子，每个本子多少钱？"
        "一个书包45元，一个铅笔盒15元，一共多少钱？"
        "有36个苹果，平均分给4个小朋友，每人几个？"
        "每包糖有8颗，买了5包，一共有多少颗糖？"
        "小华每天读15页书，4天读了多少页？"
    )
    
    local index=1
    for problem in "${problems[@]}"; do
        local card_file="$dir/problem-${index}.md"
        
        cat > "$card_file" << EOF
# 应用题解题图 #${index}

## 题目：
${problem}

## 解题步骤图：

### 第1步：理解题目 📖
\`\`\`
画出关键信息：
[提取数字和关键词]
\`\`\`

### 第2步：分析关系 🔍
\`\`\`
找出数量关系：
[什么和什么有关系？]
[是加法、减法、乘法还是除法？]
\`\`\`

### 第3步：列算式 📝
\`\`\`
写出计算式：
[根据关系列出算式]
\`\`\`

### 第4步：计算 🧮
\`\`\`
逐步计算：
[写出计算过程]
\`\`\`

### 第5步：检查 ✅
\`\`\`
验证答案：
[答案合理吗？]
[单位对吗？]
\`\`\`

## 视觉提示：

### 可以用图形表示：
\`\`\`
[这里画出示意图]
\`\`\`

### 可以用实物思考：
\`\`\`
[想象实际物品]
\`\`\`

## 类似题目练习：

1. 变数字练习：[改变题目中的数字]
2. 变情境练习：[改变题目情境]
3. 逆向练习：[已知结果，求其中一个数]

---

**问题类型**：三年级基础应用题
**难度等级**：⭐⭐⭐
**建议时间**：5-10分钟
**掌握要点**：理解题意 → 分析关系 → 列式计算
EOF
        
        ((index++))
    done
    
    echo -e "${GREEN}✅ 创建了应用题解题图${NC}"
}

# 创建学校衔接工具
create_school_tools() {
    local dir="$OUTPUT_DIR/school-tools"
    mkdir -p "$dir"
    
    echo -e "${BLUE}创建学校衔接工具...${NC}"
    
    # 课堂提示卡
    cat > "$dir/classroom-tips.md" << EOF
# 课堂学习提示卡

## 上课前准备：
1. ✅ 复习昨天学的内容
2. ✅ 准备好笔记本和笔
3. ✅ 保持积极心态
4. ✅ 告诉自己："我能学会"

## 上课时：
### 认真听讲 👂
- 眼睛看老师
- 耳朵仔细听
- 手准备好记笔记

### 积极思考 💭
- 老师提问时，心里想答案
- 不懂的地方做个标记
- 跟着老师的思路走

### 勇敢提问 ❓
- 不懂就问，这很勇敢
- 可以课后问老师
- 也可以问同学

## 数学课特别提示：

### 看到新概念时：
1. 想：这个像什么？
2. 问：这个怎么用？
3. 试：自己算一算

### 做练习题时：
1. 读题：慢慢读，划重点
2. 思考：用什么方法？
3. 计算：仔细算
4. 检查：答案合理吗？

## 情绪管理：

### 如果觉得难：
- 深呼吸，放松一下
- 告诉自己："慢慢来"
- 先做会的部分
- 不会的标记出来

### 如果做对了：
- 给自己点个赞 👍
- 记住这个感觉
- 继续努力

## 课后：

### 立即复习：
- 整理课堂笔记
- 完成作业
- 不懂的地方问妈妈

### 长期记忆：
- 制作学习卡片
- 定期复习
- 记录进步

---

**使用提示**：
可以把这个卡片放在铅笔盒里
上课前看一遍
遇到困难时看一看
EOF
    
    # 简化版提示卡（小尺寸）
    cat > "$dir/mini-tips.md" << EOF
# 数学课小贴士

## 听讲：👀👂
## 思考：💭
## 提问：❓
## 计算：🧮
## 检查：✅

## 如果难：
深呼吸 😮💨
慢慢来 🐢
先做会的 ✅
标记不会的 📌

## 记住：
你能学会！💪
错了没关系！🔄
每天进步一点！📈
EOF
    
    echo -e "${GREEN}✅ 创建了学校衔接工具${NC}"
}

# 创建使用指南
create_usage_guide() {
    local guide_file="$OUTPUT_DIR/USAGE_GUIDE.md"
    
    cat > "$guide_file" << EOF
# 三年级数学视觉学习工具使用指南

## 工具概述

本工具包旨在帮助三年级孩子：
1. **将抽象数学概念可视化**
2. **弥补学校教学的不足**
3. **建立家庭与学校的衔接**
4. **培养数学学习信心**

## 目录结构

\`\`\`
visual-cards/
├── multiplication/     # 乘法视觉卡片
├── division/          # 除法视觉卡片  
├── problem-solving/   # 应用题解题图
└── school-tools/      # 学校衔接工具
\`\`\`

## 使用方案

### 方案A：每日视觉学习（推荐）
```bash
# 每天15-20分钟
周一：学习2-3张乘法卡
周二：学习2-3张除法卡
周三：练习1道应用题
周四：复习本周内容
周五：自由选择学习
周末：休息或趣味数学
```

### 方案B：学校衔接使用
```markdown
## 课前预习：
使用视觉卡片预习明天内容

## 课堂辅助：
把简化版卡片带到学校
上课时作为提示

## 课后复习：
用解题图复习课堂内容
制作自己的视觉笔记
```

### 方案C：难点突破
```markdown
## 针对困难点：
1. 找出孩子不会的概念
2. 使用对应的视觉卡片
3. 反复练习直到掌握
4. 记录进步和成功
```

## 具体操作步骤

### 第1步：评估现状
1. 了解孩子哪些数学概念困难
2. 观察在学校的学习情况
3. 记录在家能学会的内容

### 第2步：选择工具
1. 根据困难点选择相应卡片
2. 从简单的内容开始
3. 逐步增加难度

### 第3步：实施教学
1. 使用视觉卡片讲解概念
2. 结合生活例子
3. 鼓励孩子参与
4. 及时表扬进步

### 第4步：学校衔接
1. 制作简化版学习卡
2. 与老师沟通使用方式
3. 记录学校学习反馈
4. 调整家庭教学策略

## 家长角色建议

### 从"解题者"到"学习教练"
```markdown
## 减少：
- 直接告诉答案
- 施加成绩压力
- 追求完美表现

## 增加：
- 提供学习工具
- 情感支持鼓励
- 方法指导
- 成功记录
```

### 时间投入建议
```bash
# 合理的时间分配：
每日教学：15-20分钟
材料准备：每周1-2小时
老师沟通：每月30分钟
进度评估：每月1次
```

## 效果评估

### 短期目标（1个月）：
```markdown
- [ ] 减少数学焦虑情绪
- [ ] 提高课堂参与度
- [ ] 完成基础作业
- [ ] 建立视觉学习习惯
```

### 中期目标（3个月）：
```markdown
- [ ] 掌握核心数学概念
- [ ] 提高数学考试成绩
- [ ] 建立学习自信心
- [ ] 形成自主学习能力
```

### 长期目标（6个月）：
```markdown
- [ ] 稳定数学学习成绩
- [ ] 培养数学学习兴趣
- [ ] 掌握视觉学习方法
- [ ] 应用到其他学科
```

## 注意事项

### 避免的误区：
1. **不要追求速度**：理解比进度更重要
2. **不要比较**：每个孩子学习节奏不同
3. **不要施加压力**：压力会阻碍学习
4. **不要替代老师**：家庭和学校角色不同

### 成功的关键：
1. **一致性**：坚持每天学习
2. **鼓励性**：多表扬少批评
3. **趣味性**：让学习变得有趣
4. **个性化**：根据孩子调整方法

## 资源扩展

### 可以添加的内容：
1. 分数视觉学习卡
2. 几何图形认知卡
3. 时间、金钱概念卡
4. 数学游戏和活动

### 技术工具：
1. 数学学习APP
2. 在线互动工具
3. 教育视频资源
4. 学习管理软件

---

**最后更新**：$(date '+%Y-%m-%d')
**创建者**：龙龙 🦞
**适用对象**：三年级数学学习困难儿童
**核心理念**：视觉化学习，重建信心

> 提示：每个孩子都是独特的，请根据实际情况调整使用方法。
> 重要的是学习过程，而不是完美结果。
EOF
    
    echo -e "${GREEN}📖 使用指南已创建：$guide_file${NC}"
}

# 主函数
main() {
    echo -e "${GREEN}🦞 开始创建三年级数学视觉学习工具...${NC}"
    echo "=============================================="
    
    create_multiplication_cards
    echo ""
    
    create_division_cards
    echo ""
    
    create_problem_solving_cards
    echo ""
    
    create_school_tools
    echo ""
    
    create_usage_guide
    
    echo ""
    echo -e "${GREEN}✅ 三年级数学视觉学习工具创建完成！${NC}"
    echo ""
    echo -e "${YELLOW}📁 输出目录：${NC}$OUTPUT_DIR"
    echo -e "${YELLOW}📄 使用指南：${NC}$OUTPUT_DIR/USAGE_GUIDE.md"
    echo ""
    echo -e "${BLUE}🎯 立即使用建议：${NC}"
    echo "  1. 查看乘法卡片：ls $OUTPUT_DIR/multiplication/"
    echo "  2. 查看除法卡片：ls $OUTPUT_DIR/division/"
    echo "  3. 查看解题图：ls $OUTPUT_DIR/problem-solving/"
    echo "  4. 查看学校工具：ls $OUTPUT_DIR/school-tools/"
    echo ""
    echo -e "${BLUE}💡 教育理念：${NC}"
    echo "  视觉化学习不是替代学校教学，而是补充和桥梁"
    echo "  目标：帮助孩子在学校也能自信学习"
    echo "  关键：降低焦虑，建立信心，找到方法"
}

# 执行主函数
main "$@"