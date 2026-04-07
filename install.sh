#!/bin/bash
# Agent Evolution Suite - 一键安装套件
# 包含：Hindsight Memory + Self-Evolving Agent
#
# 使用方式：
#   ./install.sh              # 交互式安装
#   ./install.sh --all       # 安装全部
#   ./install.sh --memory    # 仅安装记忆系统
#   ./install.sh --evolving  # 仅安装自我改进系统
#   ./install.sh --uninstall # 卸载

set -e

# 配置
GITHUB_USER="simer11-jing"
GITHUB_TOKEN="${GITHUB_TOKEN:-}"  # 可选，不提供也能安装公开仓库
SKILLS_DIR="${SKILLS_DIR:-$HOME/.openclaw/skills}"
WORKSPACE_DIR="${WORKSPACE_DIR:-$HOME/.openclaw/workspace}"
SUITE_DIR="$SKILLS_DIR/agent-evolution-suite"

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# 日志函数
log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# 显示标题
show_banner() {
    cat <<EOF

${CYAN}╔═══════════════════════════════════════════════════════════════╗
║                                                               ║
║     ███████╗██╗   ██╗███████╗███████╗███████╗               ║
║     ██╔════╝╚██╗ ██╔╝██╔════╝██╔════╝██╔════╝               ║
║     █████╗   ╚████╔╝ █████╗  ███████╗███████╗               ║
║     ██╔══╝    ╚██╔╝  ██╔══╝  ╚════██║╚════██║               ║
║     ███████╗   ██║   ███████╗███████║███████║               ║
║     ╚══════╝   ╚═╝   ╚══════╝╚══════╝╚══════╝               ║
║                                                               ║
║          ${NC}Agent Evolution Suite${CYAN} - AI 智能体进化套件${NC}              ║
║                                                               ║
╚═══════════════════════════════════════════════════════════════╝${NC}

EOF
}

# 显示帮助
show_help() {
    cat <<EOF
Agent Evolution Suite - AI 智能体进化套件

用法:
    ./install.sh [选项]

选项:
    --all           安装全部组件（默认）
    --memory       仅安装 Hindsight Memory
    --evolving     仅安装 Self-Evolving Agent
    --uninstall    卸载套件
    --help         显示此帮助信息

示例:
    ./install.sh              # 安装全部
    ./install.sh --memory    # 仅安装记忆系统
    ./install.sh --uninstall # 卸载

组件说明:
    1. Hindsight Memory - 四层记忆系统
       地址: https://github.com/simer11-jing/hindsight-memory

    2. Self-Evolving Agent - 自我改进系统
       地址: https://github.com/simer11-jing/self-evolving-agent

环境变量:
    GITHUB_TOKEN    GitHub 个人访问令牌（可选，公开仓库不需要）
    SKILLS_DIR      安装目录（默认: ~/.openclaw/skills）
    WORKSPACE_DIR   工作空间目录（默认: ~/.openclaw/workspace）

EOF
}

# 卸载函数
uninstall() {
    log_info "开始卸载 Agent Evolution Suite..."
    
    if [ -d "$SUITE_DIR" ]; then
        rm -rf "$SUITE_DIR"
        log_success "套件目录已删除: $SUITE_DIR"
    else
        log_warning "套件目录不存在"
    fi
    
    # 删除独立安装的组件
    if [ -d "$SKILLS_DIR/hindsight-memory" ]; then
        rm -rf "$SKILLS_DIR/hindsight-memory"
        log_success "已删除 hindsight-memory"
    fi
    
    if [ -d "$SKILLS_DIR/self-evolving-agent" ]; then
        rm -rf "$SKILLS_DIR/self-evolving-agent"
        log_success "已删除 self-evolving-agent"
    fi
    
    log_success "卸载完成！"
}

# 安装 Hindsight Memory
install_memory() {
    log_info "安装 Hindsight Memory..."
    
    local repo="hindsight-memory"
    local dest="$SKILLS_DIR/$repo"
    
    if [ -d "$dest" ]; then
        log_warning "Hindsight Memory 已安装，跳过"
        return 0
    fi
    
    # 克隆仓库
    if [ -n "$GITHUB_TOKEN" ]; then
        git clone "https://$GITHUB_TOKEN@github.com/$GITHUB_USER/$repo.git" "$dest"
    else
        git clone "https://github.com/$GITHUB_USER/$repo.git" "$dest"
    fi
    
    # 设置执行权限
    chmod +x "$dest/setup.sh" 2>/dev/null || true
    chmod +x "$dest/scripts/"*.sh 2>/dev/null || true
    
    log_success "Hindsight Memory 安装完成: $dest"
}

# 安装 Self-Evolving Agent
install_evolving() {
    log_info "安装 Self-Evolving Agent..."
    
    local repo="self-evolving-agent"
    local dest="$SKILLS_DIR/$repo"
    
    if [ -d "$dest" ]; then
        log_warning "Self-Evolving Agent 已安装，跳过"
        return 0
    fi
    
    # 克隆仓库
    if [ -n "$GITHUB_TOKEN" ]; then
        git clone "https://$GITHUB_TOKEN@github.com/$GITHUB_USER/$repo.git" "$dest"
    else
        git clone "https://github.com/$GITHUB_USER/$repo.git" "$dest"
    fi
    
    # 设置执行权限
    chmod +x "$dest/scripts/"*.sh 2>/dev/null || true
    
    log_success "Self-Evolving Agent 安装完成: $dest"
}

# 创建套件主控制器
create_suite_controller() {
    log_info "创建套件主控制器..."
    
    mkdir -p "$SUITE_DIR"
    
    # 创建套件说明文件
    cat > "$SUITE_DIR/SKILL.md" <<'EOF'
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
# 方法1：使用套件安装脚本
git clone https://github.com/simer11-jing/agent-evolution-suite.git ~/.openclaw/skills/agent-evolution-suite
cd ~/.openclaw/skills/agent-evolution-suite
./install.sh --all

# 方法2：分别安装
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

MIT License - 详见各组件 LICENSE 文件

---

_让 AI 助手不断进化，成为更好的自己！_ 🚀
EOF

    # 创建安装脚本
    cat > "$SUITE_DIR/install.sh" <<'INSTALL_EOF'
#!/bin/bash
# Agent Evolution Suite - 安装脚本
# 此脚本由套件管理器调用

set -e

GITHUB_USER="simer11-jing"
SKILLS_DIR="${SKILLS_DIR:-$HOME/.openclaw/skills}"

# 颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }

# 安装全部组件
install_all() {
    log_info "安装 Agent Evolution Suite 全部组件..."
    
    # 安装 Hindsight Memory
    if [ ! -d "$SKILLS_DIR/hindsight-memory" ]; then
        log_info "克隆 Hindsight Memory..."
        git clone "https://github.com/$GITHUB_USER/hindsight-memory.git" "$SKILLS_DIR/hindsight-memory"
        chmod +x "$SKILLS_DIR/hindsight-memory/setup.sh" 2>/dev/null || true
        chmod +x "$SKILLS_DIR/hindsight-memory/scripts/"*.sh 2>/dev/null || true
        log_success "Hindsight Memory 安装完成"
    else
        log_info "Hindsight Memory 已安装"
    fi
    
    # 安装 Self-Evolving Agent
    if [ ! -d "$SKILLS_DIR/self-evolving-agent" ]; then
        log_info "克隆 Self-Evolving Agent..."
        git clone "https://github.com/$GITHUB_USER/self-evolving-agent.git" "$SKILLS_DIR/self-evolving-agent"
        chmod +x "$SKILLS_DIR/self-evolving-agent/scripts/"*.sh 2>/dev/null || true
        log_success "Self-Evolving Agent 安装完成"
    else
        log_info "Self-Evolving Agent 已安装"
    fi
    
    log_success "Agent Evolution Suite 安装完成！"
    echo ""
    echo "下一步："
    echo "1. 配置定时任务（可选）"
    echo "2. 查看 SKILL.md 了解详细用法"
}

install_all
INSTALL_EOF

    chmod +x "$SUITE_DIR/install.sh"
    log_success "套件主控制器创建完成: $SUITE_DIR"
}

# 主函数
main() {
    show_banner
    
    case "${1:-}" in
        --help|-h)
            show_help
            exit 0
            ;;
        --uninstall)
            uninstall
            exit 0
            ;;
        --memory)
            install_memory
            create_suite_controller
            ;;
        --evolving)
            install_evolving
            create_suite_controller
            ;;
        --all|"")
            install_memory
            install_evolving
            create_suite_controller
            ;;
        *)
            log_error "未知选项: $1"
            show_help
            exit 1
            ;;
    esac
    
    echo ""
    log_success "✅ Agent Evolution Suite 安装完成！"
    echo ""
    echo "📦 已安装组件："
    [ -d "$SKILLS_DIR/hindsight-memory" ] && echo "   ✅ Hindsight Memory"
    [ -d "$SKILLS_DIR/self-evolving-agent" ] && echo "   ✅ Self-Evolving Agent"
    echo ""
    echo "📖 查看文档："
    echo "   $SUITE_DIR/SKILL.md"
    echo ""
    echo "🔧 快速开始："
    echo "   cd $SUITE_DIR"
    echo "   ./install.sh --help"
    echo ""
}

main "$@"