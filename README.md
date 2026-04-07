# Agent Evolution Suite

_AI 智能体进化套件 - 让 AI 助手不断进化_

---

## 📦 包含组件

### 1. Hindsight Memory System
四层记忆架构，智能存储与检索

**功能**：
- 🧠 四层记忆（Mental Models → Observations → World Facts → Experiences）
- 💾 持久化存储，重启不丢失
- 🔍 智能检索，多源记忆
- 📏 容量管理，自动警告
- 🔄 定期审查，自动整理

**仓库**：https://github.com/simer11-jing/hindsight-memory

### 2. Self-Evolving Agent
自动化自我改进系统

**功能**：
- 🔍 性能监控（CPU/内存/磁盘）
- 🐛 错误分析（命令失败、集成失败）
- ⚡ 优化引擎（自动触发优化）
- 📚 技能学习（分析需求缺口）
- 🔄 反馈循环（持续改进）
- 🧠 周度反思（Hindsight架构）

**仓库**：https://github.com/simer11-jing/self-evolving-agent

---

## 🚀 快速开始

### 安装

```bash
# 克隆套件仓库
git clone https://github.com/simer11-jing/agent-evolution-suite.git ~/.openclaw/skills/agent-evolution-suite

# 进入目录
cd ~/.openclaw/skills/agent-evolution-suite

# 安装全部组件
./install.sh --all

# 或分别安装
./install.sh --memory    # 仅安装记忆系统
./install.sh --evolving  # 仅安装自我改进系统
```

### 配置定时任务

```bash
crontab -e

# 添加定时任务
# 记忆提取（每小时）
0 * * * * ~/.openclaw/skills/hindsight-memory/scripts/memory-extractor.sh

# 自我改进（每天23:00）
0 23 * * * ~/.openclaw/skills/self-evolving-agent/scripts/self-improving-controller.sh
```

---

## 🔄 协作流程

```
用户对话
    ↓
┌─────────────────────────────────────┐
│      Hindsight Memory System          │
│  （记忆存储和检索）                   │
│  • 四层记忆架构                      │
│  • 记忆提取                          │
│  • 智能检索                          │
└─────────────────────────────────────┘
    ↓ 供给数据
┌─────────────────────────────────────┐
│        Self-Evolving Agent           │
│  （基于记忆优化系统）                 │
│  • 分析记忆中的错误模式              │
│  • 从学习记录中发现优化点            │
│  • 执行性能优化                      │
│  • 自动学习新技能                    │
└─────────────────────────────────────┘
    ↓ 形成闭环
    更新记忆
```

---

## 📊 组件对比

| 维度 | Hindsight Memory | Self-Evolving Agent |
|------|-----------------|---------------------|
| **核心功能** | 记忆存储与检索 | 系统性能优化 |
| **关注点** | 信息和知识 | 系统和流程 |
| **工作方式** | 被动记录 | 主动优化 |
| **类比** | 📚 图书馆 | 🔧 维修站 |

---

## 🎯 适用场景

- ✅ 希望 AI 助手自动优化性能
- ✅ 需要自动监控系统资源
- ✅ 希望 AI 能自动学习新技能
- ✅ 需要定期生成改进报告
- ✅ 希望 AI 有自我改进能力

---

## ⚠️ 注意事项

1. **权限要求**：需要写入 `~/.openclaw/skills` 目录的权限
2. **依赖组件**：需要 `git`, `jq`, `curl`, `top`, `free`, `df` 等系统工具
3. **定时任务**：建议设置在深夜运行，避免影响正常操作

---

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

---

## 📄 许可证

MIT License

---

## 🙏 致谢

- [Hindsight Memory System](https://github.com/simer11-jing/hindsight-memory)
- [Self-Evolving Agent](https://github.com/simer11-jing/self-evolving-agent)

---

_让 AI 助手不断进化，成为更好的自己！_ 🚀