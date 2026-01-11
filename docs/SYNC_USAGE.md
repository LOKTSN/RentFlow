# RentFlow 自动同步系统使用说明

## 🎯 系统概述

RentFlow项目配置了完整的自动同步系统，包括：
- **代码自动同步**到GitHub
- **聊天记录同步**到项目仓库
- **经验笔记记录**到本地文件夹

## 📋 脚本说明

### 1. auto-commit.sh - 主要自动提交脚本
```bash
# 基础用法
./auto-commit.sh "提交信息"

# 包含聊天记录同步
./auto-commit.sh "提交信息" "聊天总结内容"
```

### 2. chat-sync.sh - 聊天记录同步
```bash
./chat-sync.sh "本次聊天的总结内容"
```

### 3. note-experience.sh - 经验笔记记录
```bash
./note-experience.sh "笔记标题" "问题描述"
```

### 4. sync-to-github.sh - 手动同步
```bash
./sync-to-github.sh "提交信息"
```

### 5. quick-sync.sh - 快速同步
```bash
./quick-sync.sh  # 自动生成时间戳提交信息
```

## 🔄 工作流程

### AI编程助手工作流
1. **AI修改代码** → 自动调用 `auto-commit.sh`
2. **自动提交** → Git commit
3. **自动推送** → Git push到GitHub
4. **聊天记录** → 同步到 `docs/chat-logs/`
5. **经验记录** → 保存到 `~/DevNotes/RentFlow-Experience/`

### 手动工作流
```bash
# 快速同步所有更改
./quick-sync.sh

# 或者自定义提交信息
./auto-commit.sh "feat: 添加新功能" "实现了用户认证系统"

# 单独记录经验
./note-experience.sh "解决方案标题" "问题描述"
```

## 📁 文件结构

```
RentFlow/
├── docs/
│   ├── chat-logs/              # 聊天记录
│   │   ├── chat-summary-2026-01-12.md
│   │   └── session-*.md
│   └── SYNC_USAGE.md          # 本文档
├── auto-commit.sh             # 主要自动提交脚本
├── chat-sync.sh              # 聊天记录同步
├── note-experience.sh        # 经验笔记记录
├── sync-to-github.sh         # 手动同步
└── quick-sync.sh             # 快速同步

~/DevNotes/RentFlow-Experience/  # 经验笔记（独立目录）
├── README.md                    # 笔记索引
└── 2026-01-12_*.md             # 具体经验笔记
```

## 🤖 AI助手集成

AI助手（Cascade）已配置为：
- 每次修改代码后自动调用同步脚本
- 自动生成有意义的commit信息
- 同步维护README和文档
- 记录重要的开发经验

## ⚙️ 配置说明

### Git配置
- **远程仓库**: https://github.com/LOKTSN/RentFlow
- **主分支**: main
- **自动推送**: 通过post-commit钩子

### 目录配置
- **聊天记录**: `./docs/chat-logs/`
- **经验笔记**: `~/DevNotes/RentFlow-Experience/`

## 🔧 故障排除

### 常见问题

1. **推送失败**
   ```bash
   git pull origin main --rebase
   git push origin main
   ```

2. **权限问题**
   ```bash
   chmod +x *.sh
   ```

3. **聊天记录同步失败**
   - 检查 `docs/chat-logs/` 目录是否存在
   - 确保有写入权限

4. **经验笔记创建失败**
   - 检查 `~/DevNotes/RentFlow-Experience/` 目录
   - 确保路径正确

## 📝 使用示例

### 完整工作流示例
```bash
# 1. AI修改代码后自动执行
./auto-commit.sh "feat: 实现用户认证系统" "本次对话实现了完整的用户认证功能，包括登录、注册和权限验证"

# 2. 记录重要经验
./note-experience.sh "用户认证系统实现" "如何在RentFlow中实现安全的用户认证系统"

# 3. 快速同步其他更改
./quick-sync.sh
```

## 🎉 效果

- ✅ **自动化**: 无需手动git操作
- ✅ **记录完整**: 代码+聊天+经验全记录
- ✅ **结构化**: 清晰的文件组织
- ✅ **可追溯**: 完整的开发历史
