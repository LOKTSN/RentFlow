#!/bin/bash

# RentFlow项目自动同步到GitHub脚本
# GitHub仓库: https://github.com/LOKTSN/RentFlow
# 使用方法: ./sync-to-github.sh "提交信息"

set -e  # 遇到错误时退出

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查是否提供了提交信息
if [ $# -eq 0 ]; then
    echo -e "${YELLOW}请提供提交信息，例如: ./sync-to-github.sh \"更新功能\"${NC}"
    exit 1
fi

COMMIT_MESSAGE="$1"

echo -e "${YELLOW}开始同步到GitHub...${NC}"

# 检查是否有远程仓库
if ! git remote get-url origin > /dev/null 2>&1; then
    echo -e "${RED}错误: 未设置GitHub远程仓库${NC}"
    echo -e "${YELLOW}请先运行: git remote add origin <你的GitHub仓库URL>${NC}"
    exit 1
fi

# 添加所有更改
echo -e "${YELLOW}添加文件更改...${NC}"
git add .

# 检查是否有更改需要提交
if git diff --staged --quiet; then
    echo -e "${GREEN}没有新的更改需要提交${NC}"
    exit 0
fi

# 提交更改
echo -e "${YELLOW}提交更改: ${COMMIT_MESSAGE}${NC}"
git commit -m "$COMMIT_MESSAGE"

# 推送到GitHub
echo -e "${YELLOW}推送到GitHub...${NC}"
git push origin main

echo -e "${GREEN}✅ 成功同步到GitHub!${NC}"
