#!/bin/bash

# RentFlow聊天记录同步脚本
# 将聊天记录和总结同步到GitHub仓库
# GitHub仓库: https://github.com/LOKTSN/RentFlow

set -e

# 颜色输出
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

# 配置
CHAT_LOG_DIR="./docs/chat-logs"
EXPERIENCE_DIR="~/DevNotes/RentFlow-Experience"

# 创建聊天记录目录
mkdir -p "$CHAT_LOG_DIR"

# 获取当前时间戳
TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
DATE=$(date "+%Y-%m-%d")

echo -e "${BLUE}🤖 RentFlow Chat Sync Starting...${NC}"

# 函数：创建聊天总结
create_chat_summary() {
    local summary_file="$CHAT_LOG_DIR/chat-summary-$DATE.md"
    local session_file="$CHAT_LOG_DIR/session-$TIMESTAMP.md"
    
    echo -e "${YELLOW}📝 Creating chat summary...${NC}"
    
    # 如果提供了聊天内容参数
    if [ $# -gt 0 ]; then
        echo "# RentFlow Chat Session - $TIMESTAMP" > "$session_file"
        echo "" >> "$session_file"
        echo "## Summary" >> "$session_file"
        echo "$1" >> "$session_file"
        echo "" >> "$session_file"
        echo "## Timestamp" >> "$session_file"
        echo "- **Date**: $DATE" >> "$session_file"
        echo "- **Time**: $TIMESTAMP" >> "$session_file"
        echo "" >> "$session_file"
        echo "## Related Files Modified" >> "$session_file"
        
        # 获取最近的git提交信息
        if git log --oneline -1 > /dev/null 2>&1; then
            echo "- **Last Commit**: $(git log --oneline -1)" >> "$session_file"
        fi
        
        echo -e "${GREEN}✅ Session log created: $session_file${NC}"
    fi
    
    # 更新每日总结
    if [ ! -f "$summary_file" ]; then
        echo "# RentFlow Daily Chat Summary - $DATE" > "$summary_file"
        echo "" >> "$summary_file"
        echo "## Sessions" >> "$summary_file"
    fi
    
    echo "- [$TIMESTAMP] Session: $(basename "$session_file")" >> "$summary_file"
}

# 函数：同步到GitHub
sync_to_github() {
    echo -e "${YELLOW}🔄 Syncing chat logs to GitHub...${NC}"
    
    git add "$CHAT_LOG_DIR"
    
    if ! git diff --staged --quiet; then
        git commit -m "docs: Update chat logs and session summaries - $TIMESTAMP"
        git push origin main
        echo -e "${GREEN}✅ Chat logs synced to GitHub!${NC}"
    else
        echo -e "${YELLOW}📝 No new chat logs to sync${NC}"
    fi
}

# 主执行逻辑
if [ $# -gt 0 ]; then
    create_chat_summary "$1"
    sync_to_github
else
    echo -e "${RED}❌ Usage: $0 \"Chat summary content\"${NC}"
    echo -e "${YELLOW}Example: $0 \"Implemented auto-sync system for RentFlow project\"${NC}"
    exit 1
fi

echo -e "${GREEN}🎉 Chat sync completed!${NC}"
