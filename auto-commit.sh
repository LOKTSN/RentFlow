#!/bin/bash

# RentFlow自动提交脚本 - 每次代码修改后自动执行
# GitHub仓库: https://github.com/LOKTSN/RentFlow

set -e

# 颜色输出
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# 获取当前时间戳
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# 默认提交信息
DEFAULT_MESSAGE="feat: Auto-commit changes - $TIMESTAMP"

# 如果提供了参数，使用自定义提交信息
if [ $# -gt 0 ]; then
    COMMIT_MESSAGE="$1"
else
    COMMIT_MESSAGE="$DEFAULT_MESSAGE"
fi

echo -e "${BLUE}🚀 RentFlow Auto-Commit Starting...${NC}"
echo -e "${YELLOW}📝 Commit Message: $COMMIT_MESSAGE${NC}"

# 检查是否有更改
if git diff --quiet && git diff --staged --quiet; then
    echo -e "${GREEN}✅ No changes to commit${NC}"
    exit 0
fi

# 添加所有更改
echo -e "${YELLOW}📁 Adding all changes...${NC}"
git add .

# 提交更改
echo -e "${YELLOW}💾 Committing changes...${NC}"
git commit -m "$COMMIT_MESSAGE"

# 推送到GitHub
echo -e "${YELLOW}🌐 Pushing to GitHub...${NC}"
git push origin main

echo -e "${GREEN}✅ RentFlow successfully synced to GitHub!${NC}"
echo -e "${BLUE}🔗 Repository: https://github.com/LOKTSN/RentFlow${NC}"

# 可选：同步聊天记录（如果提供了聊天总结）
if [ $# -gt 1 ]; then
    echo -e "${YELLOW}📝 Syncing chat summary...${NC}"
    ./chat-sync.sh "$2" 2>/dev/null || echo -e "${YELLOW}⚠️  Chat sync skipped${NC}"
fi
