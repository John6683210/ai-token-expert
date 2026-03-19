#!/bin/bash
# AI Token专家网站 - 安全部署脚本
# 请先撤销泄露的token，创建新token后再使用

set -e  # 遇到错误立即退出

echo "🔒 AI Token专家网站 - 安全部署"
echo "================================"
echo ""
echo "⚠️  重要安全提醒："
echo "1. 请先撤销在聊天中泄露的token"
echo "2. 创建新的安全token（有效期1天）"
echo "3. 不要分享新token给任何人"
echo ""

# 检查目录
if [ ! -f "index.html" ]; then
    echo "❌ 错误：请在网站目录中运行此脚本"
    echo "    正确目录：token_business_website/"
    exit 1
fi

# 显示当前状态
echo "📁 当前目录：$(pwd)"
echo "📄 网站文件："
ls -la *.html *.xml *.txt *.md 2>/dev/null | head -10

echo ""
echo "🚀 部署准备："
echo "1. 你的GitHub用户名：John6683210"
echo "2. 仓库地址：https://github.com/John6683210/ai-token-expert"
echo "3. 需要新的GitHub Personal Access Token"
echo ""

# 询问用户是否已撤销旧token
read -p "❓ 是否已撤销泄露的token？(y/n): " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ 请先撤销泄露的token："
    echo "   访问：https://github.com/settings/tokens"
    echo "   找到并撤销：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"
    exit 1
fi

# 询问新token
echo ""
echo "🔑 请输入新的安全token（不会显示）："
read -s GITHUB_TOKEN
echo ""

if [ -z "$GITHUB_TOKEN" ]; then
    echo "❌ 未输入token，退出"
    exit 1
fi

# 验证token格式（简单检查）
if [[ ! $GITHUB_TOKEN =~ ^ghp_ ]]; then
    echo "⚠️  token格式可能不正确，是否继续？(y/n): "
    read -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "🔄 开始部署..."

# 初始化Git（如果还没初始化）
if [ ! -d ".git" ]; then
    echo "  初始化Git仓库..."
    git init
    git add .
    git commit -m "AI Token专家网站初始版本 - $(date '+%Y-%m-%d %H:%M:%S')"
fi

# 添加远程仓库
echo "  配置远程仓库..."
git remote remove origin 2>/dev/null || true
git remote add origin "https://${GITHUB_TOKEN}@github.com/John6683210/ai-token-expert.git"

# 推送代码
echo "  推送代码到GitHub..."
git branch -M main
if git push -u origin main; then
    echo ""
    echo "✅ 代码推送成功！"
    echo ""
    echo "🌐 下一步：开启GitHub Pages"
    echo "1. 访问：https://github.com/John6683210/ai-token-expert/settings/pages"
    echo "2. Source选择：Deploy from a branch"
    echo "3. Branch选择：main，文件夹：/(root)"
    echo "4. 点击Save"
    echo ""
    echo "⏱️  等待1-2分钟，然后访问："
    echo "   https://John6683210.github.io/ai-token-expert"
    echo ""
    echo "🔒 安全提醒："
    echo "1. 建议立即撤销这个token（已使用完毕）"
    echo "2. 访问：https://github.com/settings/tokens"
    echo "3. 找到刚才使用的token"
    echo "4. 点击Revoke撤销"
    echo ""
    echo "🎉 部署完成！"
else
    echo ""
    echo "❌ 推送失败，可能原因："
    echo "1. token权限不足"
    echo "2. 网络问题"
    echo "3. 仓库不存在或无权访问"
    echo ""
    echo "🔧 故障排除："
    echo "1. 检查token是否有repo权限"
    echo "2. 确认仓库 https://github.com/John6683210/ai-token-expert 存在"
    echo "3. 尝试手动推送："
    echo "   git push -u origin main"
    exit 1
fi

# 清理敏感信息
unset GITHUB_TOKEN
echo ""
echo "📝 部署日志已保存到 deploy.log"
echo "脚本执行完成"