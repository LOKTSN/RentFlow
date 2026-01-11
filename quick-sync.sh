#!/bin/bash

# 快速同步脚本 - 一键提交并推送所有更改
# 使用方法: ./quick-sync.sh

# 颜色输出
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# 生成自动提交信息（基于当前时间）
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
COMMIT_MESSAGE="Auto sync: $TIMESTAMP"

echo -e "${YELLOW}快速同步模式 - 自动生成提交信息${NC}"
echo -e "${YELLOW}提交信息: $COMMIT_MESSAGE${NC}"

# 添加所有更改
git add .

# 检查是否有更改
if git diff --staged --quiet; then
    echo -e "${GREEN}没有新的更改需要同步${NC}"
    exit 0
fi

# 提交并推送（post-commit钩子会自动推送）
git commit -m "$COMMIT_MESSAGE"

echo -e "${GREEN}✅ 快速同步完成!${NC}"
