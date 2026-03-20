#!/bin/bash

# 代理问题修复脚本

set -e

echo "🔧 检查代理服务状态..."

# 检查privoxy状态
echo "1. 检查Privoxy状态:"
systemctl status privoxy --no-pager | head -10

# 检查端口监听
echo ""
echo "2. 检查端口监听:"
if command -v ss &>/dev/null; then
    ss -tlnp | grep -E "(:8118|:1080)" || echo "端口未监听"
else
    netstat -tlnp 2>/dev/null | grep -E "(:8118|:1080)" || echo "端口未监听"
fi

# 测试代理连接
echo ""
echo "3. 测试代理连接:"
echo "测试直接连接..."
curl -s -o /dev/null -w "直接连接: %{http_code}\n" https://api.binance.com

echo ""
echo "测试通过代理连接..."
curl -x http://127.0.0.1:8118 -s -o /dev/null -w "代理连接: %{http_code}\n" https://api.binance.com 2>/dev/null || echo "代理连接失败"

# 检查代理配置
echo ""
echo "4. 检查代理配置:"
if [ -f /etc/privoxy/config ]; then
    echo "Privoxy配置:"
    grep -E "(listen-address|forward-socks)" /etc/privoxy/config
else
    echo "Privoxy配置文件不存在"
fi

# 临时解决方案
echo ""
echo "5. 临时解决方案:"
echo "方案A: 重启代理服务"
echo "  systemctl restart privoxy"
echo ""
echo "方案B: 检查socks5后端"
echo "  需要启动v2ray/xray/clash等socks5服务"
echo ""
echo "方案C: 修改bot配置绕过代理"
echo "  编辑bot配置文件，移除代理设置"

# 创建测试脚本
echo ""
echo "6. 创建代理测试脚本..."
cat > /tmp/test-proxy.py << 'EOF'
import requests
import os

# 测试直接连接
print("测试直接连接Binance API...")
try:
    resp = requests.get("https://api.binance.com/api/v3/ping", timeout=10)
    print(f"直接连接成功: {resp.status_code}")
except Exception as e:
    print(f"直接连接失败: {e}")

# 测试代理连接
print("\n测试通过代理连接...")
proxies = {
    'http': 'http://127.0.0.1:8118',
    'https': 'http://127.0.0.1:8118'
}
try:
    resp = requests.get("https://api.binance.com/api/v3/ping", 
                       proxies=proxies, timeout=10)
    print(f"代理连接成功: {resp.status_code}")
except Exception as e:
    print(f"代理连接失败: {e}")

print("\n建议:")
if "直接连接成功" in locals():
    print("1. 可以考虑暂时绕过代理运行bot")
else:
    print("1. 需要修复网络连接或代理")
EOF

echo "测试脚本已创建: /tmp/test-proxy.py"
echo "运行: python3 /tmp/test-proxy.py"

echo ""
echo "🦞 龙龙建议:"
echo "1. 先运行测试脚本确认问题"
echo "2. 如果socks5代理不存在，考虑:"
echo "   - 启动socks5代理服务"
echo "   - 或修改bot代码绕过代理"
echo "3. multi-dca-bot已配置完成，等待代理修复"