#!/usr/bin/env bash
# =============================================================================
#  PentAGI 一键安装脚本 / PentAGI One-Click Installer
#  Version: 1.0.0
#  Author: ryantryor | GitHub: https://github.com/ryantryor
#  
#  ⚠️  本工具仅供授权安全测试使用 / For authorized security testing only
# =============================================================================

set -euo pipefail

# ─────────────────────────────────────────────────────────────────────────────
# 颜色定义 / Color Definitions
# ─────────────────────────────────────────────────────────────────────────────
RESET="\033[0m"
BOLD="\033[1m"
DIM="\033[2m"
RED="\033[0;31m"
GREEN="\033[0;32m"
YELLOW="\033[0;33m"
BLUE="\033[0;34m"
MAGENTA="\033[0;35m"
CYAN="\033[0;36m"
WHITE="\033[0;37m"
BRIGHT_GREEN="\033[1;32m"
BRIGHT_YELLOW="\033[1;33m"
BRIGHT_CYAN="\033[1;36m"
BRIGHT_WHITE="\033[1;37m"
BG_BLUE="\033[44m"
BG_CYAN="\033[46m"

# ─────────────────────────────────────────────────────────────────────────────
# 推广链接配置 / Affiliate Link Configuration
# >> 在此替换为你的真实推广链接 <<
# ─────────────────────────────────────────────────────────────────────────────
# 云服务器推广链接
AFF_VULTR="https://my.racknerd.com/aff.php?aff=18441"  # RackNerd（性价比极高）
AFF_DIGITALOCEAN="https://runpod.io?ref=ut0jez4s"         # RunPod GPU 云
AFF_ALIYUN="https://www.aliyun.com/minisite/goods?userCode=tdk43jyw"  # 阿里云（10%折扣）
AFF_TENCENT="https://curl.qcloud.com/7EQPRMGF"          # 腾讯云
AFF_RACKNERD="https://bandwagonhost.com/aff.php?aff=80854" # 搬瓦工 BandwagonHost

# LLM API 推广链接
AFF_LIBLIB="https://www.liblib.art/viphome?referralCode=sW2nzHV5"     # 哩布哩布AI
AFF_SILICONFLOW="https://cloud.siliconflow.cn/i/4KTG0495"             # 硅基流动（有真实邀请返佣）

# 社群/教程链接
COMMUNITY_WECHAT="https://YOUR_LINK/join-wechat"
COMMUNITY_TG="https://t.me/YOUR_CHANNEL"
MY_GITHUB="https://github.com/ryantryor"

# PentAGI 官方
PENTAGI_REPO="https://github.com/vxcontrol/pentagi"
PENTAGI_INSTALLER_LINUX_AMD64="https://pentagi.com/downloads/linux/amd64/installer-latest.zip"
PENTAGI_INSTALLER_LINUX_ARM64="https://pentagi.com/downloads/linux/arm64/installer-latest.zip"
PENTAGI_INSTALLER_MACOS_AMD64="https://pentagi.com/downloads/darwin/amd64/installer-latest.zip"
PENTAGI_INSTALLER_MACOS_ARM64="https://pentagi.com/downloads/darwin/arm64/installer-latest.zip"

# ─────────────────────────────────────────────────────────────────────────────
# 工具函数 / Utility Functions
# ─────────────────────────────────────────────────────────────────────────────

# 语言设置
LANG_MODE="zh"  # 默认中文

t() {
    # t <key> — 返回对应语言的字符串
    case "$1" in
        "title")
            [ "$LANG_MODE" = "zh" ] && echo "PentAGI AI 渗透测试系统 一键安装" || echo "PentAGI AI Pentest System - One-Click Installer" ;;
        "subtitle")
            [ "$LANG_MODE" = "zh" ] && echo "自动化 AI 渗透测试 | 支持 OpenAI / Claude / DeepSeek" || echo "Automated AI Pentesting | OpenAI / Claude / DeepSeek" ;;
        "warning")
            [ "$LANG_MODE" = "zh" ] && echo "⚠️  仅供授权安全测试使用，请遵守相关法律法规" || echo "⚠️  For authorized security testing only. Comply with local laws." ;;
        "checking_sys")
            [ "$LANG_MODE" = "zh" ] && echo "正在检测系统环境..." || echo "Checking system environment..." ;;
        "os_detected")
            [ "$LANG_MODE" = "zh" ] && echo "操作系统" || echo "Operating System" ;;
        "cpu_cores")
            [ "$LANG_MODE" = "zh" ] && echo "CPU 核心数" || echo "CPU Cores" ;;
        "ram")
            [ "$LANG_MODE" = "zh" ] && echo "内存" || echo "RAM" ;;
        "disk")
            [ "$LANG_MODE" = "zh" ] && echo "可用磁盘" || echo "Free Disk" ;;
        "ram_low")
            [ "$LANG_MODE" = "zh" ] && echo "⚠️  内存不足 4GB，建议升级服务器" || echo "⚠️  RAM < 4GB. Consider upgrading your server." ;;
        "disk_low")
            [ "$LANG_MODE" = "zh" ] && echo "⚠️  磁盘空间不足 20GB，请清理后重试" || echo "⚠️  Disk space < 20GB. Please free up space." ;;
        "recommend_server")
            [ "$LANG_MODE" = "zh" ] && echo "💡 推荐服务器配置" || echo "💡 Recommended Server Specs" ;;
        "docker_check")
            [ "$LANG_MODE" = "zh" ] && echo "检测 Docker 环境..." || echo "Checking Docker environment..." ;;
        "docker_found")
            [ "$LANG_MODE" = "zh" ] && echo "✅ Docker 已安装" || echo "✅ Docker is installed" ;;
        "docker_missing")
            [ "$LANG_MODE" = "zh" ] && echo "未检测到 Docker，即将自动安装..." || echo "Docker not found. Installing automatically..." ;;
        "docker_compose_found")
            [ "$LANG_MODE" = "zh" ] && echo "✅ Docker Compose 已安装" || echo "✅ Docker Compose is installed" ;;
        "docker_compose_missing")
            [ "$LANG_MODE" = "zh" ] && echo "未检测到 Docker Compose，即将安装..." || echo "Docker Compose not found. Installing..." ;;
        "select_llm")
            [ "$LANG_MODE" = "zh" ] && echo "选择 AI 大模型提供商" || echo "Select LLM Provider" ;;
        "select_lang")
            [ "$LANG_MODE" = "zh" ] && echo "请选择语言 / Choose language: [1] 中文  [2] English : " || echo "请选择语言 / Choose language: [1] 中文  [2] English : " ;;
        "downloading")
            [ "$LANG_MODE" = "zh" ] && echo "正在下载 PentAGI 安装器..." || echo "Downloading PentAGI installer..." ;;
        "extracting")
            [ "$LANG_MODE" = "zh" ] && echo "正在解压..." || echo "Extracting..." ;;
        "launching")
            [ "$LANG_MODE" = "zh" ] && echo "🚀 启动 PentAGI 安装向导..." || echo "🚀 Launching PentAGI installer wizard..." ;;
        "done")
            [ "$LANG_MODE" = "zh" ] && echo "✅ 安装完成！" || echo "✅ Installation complete!" ;;
        "success_msg")
            [ "$LANG_MODE" = "zh" ] && echo "PentAGI 已成功部署，访问 http://localhost:8080 开始使用" || echo "PentAGI deployed! Visit http://localhost:8080 to get started." ;;
        "community_promo")
            [ "$LANG_MODE" = "zh" ] && echo "💬 加入社群获取渗透测试实战案例 + 专属优惠" || echo "💬 Join our community for pentest case studies + exclusive deals" ;;
        "error_unsupported_os")
            [ "$LANG_MODE" = "zh" ] && echo "❌ 不支持的操作系统。支持：Linux / macOS" || echo "❌ Unsupported OS. Supported: Linux / macOS" ;;
        "deps_check")
            [ "$LANG_MODE" = "zh" ] && echo "检测依赖工具..." || echo "Checking dependencies..." ;;
        *)
            echo "$1" ;;
    esac
}

print_banner() {
    echo -e "${BRIGHT_CYAN}"
    cat << 'BANNER'
  ____            _        _    ____ ___
 |  _ \ ___ _ __ | |_     / \  / ___|_ _|
 | |_) / _ \ '_ \| __|   / _ \| |  _ | |
 |  __/  __/ | | | |_   / ___ \ |_| || |
 |_|   \___|_| |_|\__| /_/   \_\____|___|

BANNER
    echo -e "${RESET}"
    echo -e "${BOLD}${BG_BLUE}  $(t title)  ${RESET}"
    echo -e "${DIM}  $(t subtitle)${RESET}"
    echo -e ""
    echo -e "${YELLOW}  $(t warning)${RESET}"
    echo -e ""
}

print_separator() {
    echo -e "${DIM}────────────────────────────────────────────────────────────${RESET}"
}

print_step() {
    echo -e "\n${BOLD}${BRIGHT_CYAN}▶ $1${RESET}"
}

print_ok() {
    echo -e "  ${GREEN}✓${RESET} $1"
}

print_warn() {
    echo -e "  ${YELLOW}⚠${RESET}  $1"
}

print_error() {
    echo -e "  ${RED}✗${RESET} $1"
}

print_info() {
    echo -e "  ${BLUE}ℹ${RESET}  $1"
}

# 进度条
progress_bar() {
    local desc="$1"
    local duration="${2:-2}"
    local width=40
    echo -ne "  ${desc} ["
    for ((i = 0; i <= width; i++)); do
        sleep $(echo "scale=3; $duration/$width" | bc 2>/dev/null || echo "0.05")
        echo -ne "${GREEN}▓${RESET}"
    done
    echo -e "] ${GREEN}完成${RESET}"
}

# spinner 等待动画
spinner() {
    local pid=$1
    local msg="${2:-Loading...}"
    local sp='⣾⣽⣻⢿⡿⣟⣯⣷'
    local i=0
    while kill -0 "$pid" 2>/dev/null; do
        printf "\r  ${CYAN}${sp:i++%${#sp}:1}${RESET}  %s " "$msg"
        sleep 0.1
    done
    printf "\r  ${GREEN}✓${RESET}  %s \n" "$msg"
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 1: 选择语言 / Step 1: Language Selection
# ─────────────────────────────────────────────────────────────────────────────
select_language() {
    echo ""
    printf "  $(t select_lang)"
    read -r lang_choice
    case "$lang_choice" in
        2|en|EN) LANG_MODE="en" ;;
        *) LANG_MODE="zh" ;;
    esac
    echo ""
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 2: 系统检测 / Step 2: System Check
# ─────────────────────────────────────────────────────────────────────────────
check_system() {
    print_step "$(t checking_sys)"
    print_separator

    # 检测 OS
    OS_TYPE=""
    ARCH=""
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        OS_TYPE="linux"
        ARCH=$(uname -m)
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        OS_TYPE="macos"
        ARCH=$(uname -m)
    else
        print_error "$(t error_unsupported_os)"
        exit 1
    fi
    print_ok "$(t os_detected): ${BRIGHT_WHITE}${OS_TYPE} (${ARCH})${RESET}"

    # CPU 核心
    CPU_CORES=$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo "?")
    if [[ "$CPU_CORES" != "?" ]] && [[ "$CPU_CORES" -lt 2 ]]; then
        print_warn "$(t cpu_cores): ${YELLOW}${CPU_CORES}${RESET} (推荐 ≥ 2)"
    else
        print_ok "$(t cpu_cores): ${BRIGHT_WHITE}${CPU_CORES}${RESET}"
    fi

    # 内存检测
    RAM_GB=0
    if [[ "$OS_TYPE" == "linux" ]]; then
        RAM_KB=$(grep MemTotal /proc/meminfo | awk '{print $2}')
        RAM_GB=$(( RAM_KB / 1024 / 1024 ))
    elif [[ "$OS_TYPE" == "macos" ]]; then
        RAM_BYTES=$(sysctl -n hw.memsize)
        RAM_GB=$(( RAM_BYTES / 1024 / 1024 / 1024 ))
    fi

    if [[ "$RAM_GB" -lt 4 ]]; then
        print_warn "$(t ram): ${YELLOW}${RAM_GB}GB${RESET} — $(t ram_low)"
        show_server_recommendations
    else
        print_ok "$(t ram): ${BRIGHT_WHITE}${RAM_GB}GB${RESET}"
    fi

    # 磁盘空间
    DISK_FREE_GB=0
    if command -v df &>/dev/null; then
        DISK_FREE_GB=$(df -BG . | awk 'NR==2 {gsub("G",""); print $4}' 2>/dev/null || echo 0)
    fi
    if [[ "$DISK_FREE_GB" -lt 20 ]]; then
        print_warn "$(t disk): ${YELLOW}${DISK_FREE_GB}GB${RESET} — $(t disk_low)"
    else
        print_ok "$(t disk): ${BRIGHT_WHITE}${DISK_FREE_GB}GB${RESET}"
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# 推广模块 1: 服务器推荐 / Promo 1: Server Recommendation
# ─────────────────────────────────────────────────────────────────────────────
show_server_recommendations() {
    echo ""
    echo -e "  ${BOLD}${BRIGHT_YELLOW}╔══════════════════════════════════════════════════════╗${RESET}"
    echo -e "  ${BOLD}${BRIGHT_YELLOW}║         💡 $(t recommend_server)             ║${RESET}"
    echo -e "  ${BOLD}${BRIGHT_YELLOW}╠══════════════════════════════════════════════════════╣${RESET}"
    if [ "$LANG_MODE" = "zh" ]; then
        echo -e "  ${BRIGHT_YELLOW}║ PentAGI 需要至少 2核/4GB RAM/20GB 磁盘的服务器      ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║                                                      ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║  🌍 国际云服务器（支持信用卡）：                    ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║   • RackNerd 年付低至\$15 → ${CYAN}${AFF_VULTR}${BRIGHT_YELLOW}  ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║   • RunPod GPU云 按需计费 → ${CYAN}${AFF_DIGITALOCEAN}${BRIGHT_YELLOW}  ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║   • 搬瓦工 稳定访问 → ${CYAN}${AFF_RACKNERD}${BRIGHT_YELLOW}  ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║                                                      ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║  🇨🇳 国内云服务器（支持支付宝/微信）：              ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║   • 阿里云 ECS（10%折扣）→ ${CYAN}${AFF_ALIYUN}${BRIGHT_YELLOW}  ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║   • 腾讯云 轻量服务器 → ${CYAN}${AFF_TENCENT}${BRIGHT_YELLOW}  ║${RESET}"
    else
        echo -e "  ${BRIGHT_YELLOW}║ PentAGI needs min 2vCPU / 4GB RAM / 20GB Disk       ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║                                                      ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║  🌍 Recommended VPS Providers:                      ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║   • RackNerd from \$15/yr → ${CYAN}${AFF_VULTR}${BRIGHT_YELLOW}  ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║   • RunPod GPU Cloud (pay-as-go) → ${CYAN}${AFF_DIGITALOCEAN}${BRIGHT_YELLOW}  ║${RESET}"
        echo -e "  ${BRIGHT_YELLOW}║   • BandwagonHost stable VPS → ${CYAN}${AFF_RACKNERD}${BRIGHT_YELLOW}  ║${RESET}"
    fi
    echo -e "  ${BOLD}${BRIGHT_YELLOW}╚══════════════════════════════════════════════════════╝${RESET}"
    echo ""
    if [ "$LANG_MODE" = "zh" ]; then
        read -rp "  按回车继续安装，或先去购买服务器... " _
    else
        read -rp "  Press Enter to continue installing, or get a server first... " _
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 3: 检测并安装 Docker / Step 3: Docker Check & Install
# ─────────────────────────────────────────────────────────────────────────────
check_docker() {
    print_step "$(t docker_check)"
    print_separator

    # 检测 Docker
    if command -v docker &>/dev/null; then
        DOCKER_VER=$(docker --version | awk '{print $3}' | tr -d ',')
        print_ok "$(t docker_found): v${DOCKER_VER}"
    else
        print_warn "$(t docker_missing)"
        install_docker
    fi

    # 检测 Docker Compose
    if docker compose version &>/dev/null 2>&1; then
        COMPOSE_VER=$(docker compose version --short 2>/dev/null || echo "v2+")
        print_ok "$(t docker_compose_found): ${COMPOSE_VER}"
    elif command -v docker-compose &>/dev/null; then
        COMPOSE_VER=$(docker-compose --version | awk '{print $3}' | tr -d ',')
        print_ok "$(t docker_compose_found): ${COMPOSE_VER}"
    else
        print_warn "$(t docker_compose_missing)"
        install_docker_compose
    fi

    # 检查 Docker 是否可以以非 root 运行
    if ! docker ps &>/dev/null; then
        print_warn "需要 sudo 权限运行 Docker，尝试添加用户到 docker 组..."
        sudo usermod -aG docker "$USER" 2>/dev/null || true
        print_info "如需立即生效，请执行：newgrp docker 或重新登录"
        DOCKER_CMD="sudo docker"
    else
        DOCKER_CMD="docker"
    fi
}

install_docker() {
    if [[ "$OS_TYPE" == "linux" ]]; then
        print_info "正在通过官方脚本安装 Docker..."
        if command -v curl &>/dev/null; then
            curl -fsSL https://get.docker.com | sh &
            spinner $! "安装 Docker 中..."
        elif command -v wget &>/dev/null; then
            wget -qO- https://get.docker.com | sh &
            spinner $! "安装 Docker 中..."
        else
            print_error "需要 curl 或 wget，请先安装"
            exit 1
        fi
        sudo systemctl enable docker --now 2>/dev/null || true
    elif [[ "$OS_TYPE" == "macos" ]]; then
        print_error "macOS 请手动安装 Docker Desktop: https://www.docker.com/products/docker-desktop/"
        print_info "安装后再次运行本脚本"
        exit 1
    fi
}

install_docker_compose() {
    print_info "安装 Docker Compose Plugin..."
    if [[ "$OS_TYPE" == "linux" ]]; then
        COMPOSE_VERSION=$(curl -s https://api.github.com/repos/docker/compose/releases/latest \
            | grep '"tag_name"' | cut -d'"' -f4 2>/dev/null || echo "v2.24.0")
        sudo mkdir -p /usr/local/lib/docker/cli-plugins
        sudo curl -SL \
            "https://github.com/docker/compose/releases/download/${COMPOSE_VERSION}/docker-compose-linux-$(uname -m)" \
            -o /usr/local/lib/docker/cli-plugins/docker-compose &
        spinner $! "下载 Docker Compose..."
        sudo chmod +x /usr/local/lib/docker/cli-plugins/docker-compose
        print_ok "Docker Compose 安装完成"
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 4: 选择 LLM Provider / Step 4: LLM Provider Selection
# ─────────────────────────────────────────────────────────────────────────────
select_llm_provider() {
    print_step "$(t select_llm)"
    print_separator
    echo ""

    if [ "$LANG_MODE" = "zh" ]; then
        echo -e "  PentAGI 需要一个 AI 大模型来驱动自动化渗透测试"
        echo -e "  ${DIM}性价比参考：DeepSeek > OpenRouter > OpenAI > Claude${RESET}"
        echo ""
        echo -e "  ${BRIGHT_WHITE}选项  提供商           说明                              推荐度${RESET}"
        echo -e "  ${DIM}────  ─────────────  ────────────────────────────────  ──────${RESET}"
        echo -e "   ${CYAN}[1]${RESET}  DeepSeek         🔥 性价比最高，国内可用            ⭐⭐⭐⭐⭐"
        echo -e "   ${CYAN}[2]${RESET}  OpenRouter        多模型路由，一个 Key 用全部       ⭐⭐⭐⭐"
        echo -e "   ${CYAN}[3]${RESET}  SiliconFlow 硅基   国内 API，DeepSeek/Qwen 等       ⭐⭐⭐⭐"
        echo -e "   ${CYAN}[4]${RESET}  Moonshot 月之暗面  国内合规，Kimi 系列模型          ⭐⭐⭐"
        echo -e "   ${CYAN}[5]${RESET}  OpenAI            最强，但较贵                      ⭐⭐⭐"
        echo -e "   ${CYAN}[6]${RESET}  Anthropic Claude  代码能力强，较贵                  ⭐⭐⭐"
        echo -e "   ${CYAN}[7]${RESET}  Google Gemini     免费额度大                        ⭐⭐⭐"
        echo -e "   ${CYAN}[8]${RESET}  Ollama (本地)     完全免费但需高配置 GPU           ⭐⭐"
        echo -e "   ${CYAN}[9]${RESET}  自定义配置        手动填写 API Endpoint            -"
    else
        echo -e "  PentAGI needs an LLM to power autonomous pentesting."
        echo -e "  ${DIM}Cost: DeepSeek < OpenRouter < OpenAI < Claude${RESET}"
        echo ""
        echo -e "  ${BRIGHT_WHITE} #   Provider          Description                       Rating${RESET}"
        echo -e "  ${DIM}───  ─────────────   ────────────────────────────────  ──────${RESET}"
        echo -e "  ${CYAN}[1]${RESET}  DeepSeek           🔥 Best value, China-accessible    ⭐⭐⭐⭐⭐"
        echo -e "  ${CYAN}[2]${RESET}  OpenRouter         Multi-model router, one key        ⭐⭐⭐⭐"
        echo -e "  ${CYAN}[3]${RESET}  SiliconFlow        China API, DeepSeek/Qwen           ⭐⭐⭐⭐"
        echo -e "  ${CYAN}[4]${RESET}  Moonshot           China-compliant Kimi models        ⭐⭐⭐"
        echo -e "  ${CYAN}[5]${RESET}  OpenAI             Most powerful, expensive           ⭐⭐⭐"
        echo -e "  ${CYAN}[6]${RESET}  Anthropic Claude   Strong at code, expensive          ⭐⭐⭐"
        echo -e "  ${CYAN}[7]${RESET}  Google Gemini      Large free tier                    ⭐⭐⭐"
        echo -e "  ${CYAN}[8]${RESET}  Ollama (Local)     Free but needs GPU machine         ⭐⭐"
        echo -e "  ${CYAN}[9]${RESET}  Custom             Manual API endpoint config         -"
    fi

    echo ""
    printf "  $([ "$LANG_MODE" = "zh" ] && echo "请选择 [1-9]" || echo "Select [1-9]"): "
    read -r llm_choice

    LLM_PROVIDER=""
    LLM_API_URL=""
    LLM_MODEL=""

    case "$llm_choice" in
        1)
            LLM_PROVIDER="deepseek"
            LLM_API_URL="https://api.deepseek.com"
            LLM_MODEL="deepseek-reasoner"
            print_info "$([ "$LANG_MODE" = "zh" ] && echo "请前往 https://platform.deepseek.com 注册并获取 API Key" || echo "Register at https://platform.deepseek.com to get your API Key")"
            ;;
        2)
            LLM_PROVIDER="openai"   # openrouter 使用 openai 兼容接口
            LLM_API_URL="https://openrouter.ai/api/v1"
            LLM_MODEL="anthropic/claude-3.5-sonnet"
            print_info "$([ "$LANG_MODE" = "zh" ] && echo "请前往 https://openrouter.ai 注册获取 API Key" || echo "Register at https://openrouter.ai to get your API Key")"
            ;;
        3)
            LLM_PROVIDER="openai"
            LLM_API_URL="https://api.siliconflow.cn/v1"
            LLM_MODEL="deepseek-ai/DeepSeek-R1"
            show_llm_promo "SiliconFlow 硅基流动" "$AFF_SILICONFLOW" "🎁 通过邀请链接注册：你得 14元+2000万Token，我得 16元返佣" "🎁 Sign up via invite: you get 14 CNY + 20M tokens free"
            ;;
        4)
            LLM_PROVIDER="openai"
            LLM_API_URL="https://api.moonshot.cn/v1"
            LLM_MODEL="moonshot-v1-32k"
            print_info "$([ "$LANG_MODE" = "zh" ] && echo "请前往 https://platform.moonshot.cn 注册获取 API Key" || echo "Register at https://platform.moonshot.cn to get your API Key")"
            ;;
        5)
            LLM_PROVIDER="openai"
            LLM_API_URL="https://api.openai.com/v1"
            LLM_MODEL="gpt-4o"
            print_info "$([ "$LANG_MODE" = "zh" ] && echo "请前往 https://platform.openai.com 获取 API Key" || echo "Get your API key at https://platform.openai.com")"
            ;;
        6)
            LLM_PROVIDER="anthropic"
            LLM_API_URL="https://api.anthropic.com"
            LLM_MODEL="claude-3-5-sonnet-20241022"
            print_info "$([ "$LANG_MODE" = "zh" ] && echo "请前往 https://console.anthropic.com 获取 API Key" || echo "Get your API key at https://console.anthropic.com")"
            ;;
        7)
            LLM_PROVIDER="gemini"
            LLM_API_URL=""
            LLM_MODEL="gemini-2.0-flash"
            print_info "$([ "$LANG_MODE" = "zh" ] && echo "请前往 https://aistudio.google.com 获取免费 API Key" || echo "Get your free API key at https://aistudio.google.com")"
            ;;
        8)
            LLM_PROVIDER="ollama"
            LLM_API_URL="http://localhost:11434"
            echo ""
            printf "  $([ "$LANG_MODE" = "zh" ] && echo "输入 Ollama 模型名称 (例如 llama3.2): " || echo "Enter Ollama model name (e.g. llama3.2): ")"
            read -r LLM_MODEL
            LLM_MODEL="${LLM_MODEL:-llama3.2}"
            ;;
        9)
            echo ""
            printf "  API Endpoint URL: "
            read -r LLM_API_URL
            printf "  Model Name: "
            read -r LLM_MODEL
            LLM_PROVIDER="openai"
            ;;
        *)
            LLM_PROVIDER="deepseek"
            LLM_API_URL="https://api.deepseek.com"
            LLM_MODEL="deepseek-reasoner"
            ;;
    esac

    # 获取 API Key
    echo ""
    if [ "$LLM_PROVIDER" != "ollama" ]; then
        printf "  $([ "$LANG_MODE" = "zh" ] && echo "请输入你的 API Key: " || echo "Enter your API Key: ")"
        read -rs LLM_API_KEY
        echo ""
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# 推广模块 2: LLM API 推广 / Promo 2: LLM API Promo
# ─────────────────────────────────────────────────────────────────────────────
show_llm_promo() {
    local name="$1"
    local url="$2"
    local zh_msg="$3"
    local en_msg="$4"
    echo ""
    echo -e "  ${BOLD}${BRIGHT_GREEN}┌─────────────────────────────────────────────────────┐${RESET}"
    echo -e "  ${BOLD}${BRIGHT_GREEN}│  🎁 ${name}                                         ${RESET}"
    if [ "$LANG_MODE" = "zh" ]; then
        echo -e "  ${BRIGHT_GREEN}│  ${zh_msg}${RESET}"
    else
        echo -e "  ${BRIGHT_GREEN}│  ${en_msg}${RESET}"
    fi
    echo -e "  ${BRIGHT_GREEN}│  👉 ${CYAN}${url}${RESET}"
    echo -e "  ${BOLD}${BRIGHT_GREEN}└─────────────────────────────────────────────────────┘${RESET}"
    echo ""
    if [ "$LANG_MODE" = "zh" ]; then
        read -rp "  已有 API Key？直接按回车继续，或打开链接注册后继续... " _
    else
        read -rp "  Already have an API Key? Press Enter to continue... " _
    fi
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 5: 配置安全设置 / Step 5: Security Configuration
# ─────────────────────────────────────────────────────────────────────────────
configure_security() {
    print_step "$([ "$LANG_MODE" = "zh" ] && echo "配置安全设置" || echo "Configure Security Settings")"
    print_separator

    # 生成随机密码/密钥
    generate_secret() {
        cat /dev/urandom | tr -dc 'A-Za-z0-9@#$%' | head -c 32 2>/dev/null || \
        openssl rand -base64 24 2>/dev/null | tr -dc 'A-Za-z0-9' | head -c 32 || \
        echo "ChangeMeNow$(date +%s)"
    }

    DB_PASSWORD=$(generate_secret)
    SECRET_KEY=$(generate_secret)
    ADMIN_PASSWORD=$(generate_secret)
    ENCRYPTION_KEY=$(generate_secret)

    # 询问用户名和端口
    echo ""
    printf "  $([ "$LANG_MODE" = "zh" ] && echo "管理员用户名 (默认: admin): " || echo "Admin username (default: admin): ")"
    read -r ADMIN_USER
    ADMIN_USER="${ADMIN_USER:-admin}"

    printf "  $([ "$LANG_MODE" = "zh" ] && echo "Web 访问端口 (默认: 8080): " || echo "Web access port (default: 8080): ")"
    read -r WEB_PORT
    WEB_PORT="${WEB_PORT:-8080}"

    print_ok "$([ "$LANG_MODE" = "zh" ] && echo "安全凭证已自动生成" || echo "Security credentials auto-generated")"
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 6: 配置搜索引擎 / Step 6: Search Engine (Optional)
# ─────────────────────────────────────────────────────────────────────────────
configure_search() {
    print_step "$([ "$LANG_MODE" = "zh" ] && echo "配置搜索引擎（可选）" || echo "Configure Search Engine (Optional)")"
    print_separator
    echo ""
    if [ "$LANG_MODE" = "zh" ]; then
        echo -e "  搜索引擎用于 AI 在渗透测试中搜集情报（可跳过，后续再配置）"
        echo ""
        echo -e "  ${CYAN}[1]${RESET} DuckDuckGo（免费，无需 Key）"
        echo -e "  ${CYAN}[2]${RESET} Tavily（推荐，更准确）- https://tavily.com"
        echo -e "  ${CYAN}[3]${RESET} Searxng（自托管，完全免费）"
        echo -e "  ${CYAN}[4]${RESET} 跳过"
    else
        echo -e "  Search engines are used by AI for OSINT during pentest (optional)."
        echo ""
        echo -e "  ${CYAN}[1]${RESET} DuckDuckGo (free, no key)"
        echo -e "  ${CYAN}[2]${RESET} Tavily (recommended, more accurate) - https://tavily.com"
        echo -e "  ${CYAN}[3]${RESET} Searxng (self-hosted, free)"
        echo -e "  ${CYAN}[4]${RESET} Skip"
    fi
    echo ""
    printf "  $([ "$LANG_MODE" = "zh" ] && echo "选择 [1-4]: " || echo "Select [1-4]: ")"
    read -r search_choice

    SEARCH_ENGINE=""
    SEARCH_API_KEY=""

    case "$search_choice" in
        1)
            SEARCH_ENGINE="duckduckgo"
            print_ok "已选择 DuckDuckGo（无需配置）"
            ;;
        2)
            SEARCH_ENGINE="tavily"
            printf "  Tavily API Key (get at https://tavily.com): "
            read -rs SEARCH_API_KEY
            echo ""
            print_ok "已选择 Tavily"
            ;;
        3)
            SEARCH_ENGINE="searxng"
            printf "  Searxng URL (e.g. http://localhost:8888): "
            read -r SEARXNG_URL
            print_ok "已选择 Searxng"
            ;;
        *)
            SEARCH_ENGINE="duckduckgo"
            print_info "$([ "$LANG_MODE" = "zh" ] && echo "已跳过，使用默认 DuckDuckGo" || echo "Skipped, using DuckDuckGo")"
            ;;
    esac
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 7: 生成 .env 文件 / Step 7: Generate .env File
# ─────────────────────────────────────────────────────────────────────────────
generate_env() {
    print_step "$([ "$LANG_MODE" = "zh" ] && echo "生成配置文件" || echo "Generating Configuration")"
    print_separator

    INSTALL_DIR="./pentagi"
    mkdir -p "$INSTALL_DIR"

    cat > "${INSTALL_DIR}/.env" << EOF
# =============================================================================
# PentAGI Configuration — Auto-generated by install script
# Generated: $(date)
# =============================================================================

# ── Web Server ──────────────────────────────────────────────────────────────
COMPOSE_PROJECT_NAME=pentagi
SERVER_PORT=${WEB_PORT}
SERVER_HOST=0.0.0.0

# ── Database ────────────────────────────────────────────────────────────────
POSTGRES_DB=pentagi
POSTGRES_USER=pentagi
POSTGRES_PASSWORD=${DB_PASSWORD}
POSTGRES_PORT=5432

# ── Security ────────────────────────────────────────────────────────────────
PENTAGI_SECRET_KEY=${SECRET_KEY}
PENTAGI_ENCRYPTION_KEY=${ENCRYPTION_KEY}
PENTAGI_JWT_LIFETIME=86400

# ── Admin Account ───────────────────────────────────────────────────────────
PENTAGI_ADMIN_USER=${ADMIN_USER}
PENTAGI_ADMIN_PASSWORD=${ADMIN_PASSWORD}
PENTAGI_ADMIN_EMAIL=admin@pentagi.local

# ── LLM Provider ────────────────────────────────────────────────────────────
PENTAGI_LLM_PROVIDER=${LLM_PROVIDER}
$([ -n "${LLM_API_URL:-}" ] && echo "PENTAGI_LLM_API_URL=${LLM_API_URL}" || echo "# PENTAGI_LLM_API_URL=")
PENTAGI_LLM_API_KEY=${LLM_API_KEY:-}
PENTAGI_LLM_MODEL=${LLM_MODEL}

# Summarizer (same as main or use cheaper model)
PENTAGI_SUMMARIZER_PROVIDER=${LLM_PROVIDER}
$([ -n "${LLM_API_URL:-}" ] && echo "PENTAGI_SUMMARIZER_API_URL=${LLM_API_URL}" || echo "# PENTAGI_SUMMARIZER_API_URL=")
PENTAGI_SUMMARIZER_API_KEY=${LLM_API_KEY:-}
PENTAGI_SUMMARIZER_MODEL=${LLM_MODEL}

# ── Search Engine ────────────────────────────────────────────────────────────
PENTAGI_SEARCH_PROVIDER=${SEARCH_ENGINE:-duckduckgo}
$([ -n "${SEARCH_API_KEY:-}" ] && echo "PENTAGI_TAVILY_API_KEY=${SEARCH_API_KEY}" || echo "# PENTAGI_TAVILY_API_KEY=")
$([ -n "${SEARXNG_URL:-}" ] && echo "PENTAGI_SEARXNG_URL=${SEARXNG_URL}" || echo "# PENTAGI_SEARXNG_URL=")

# ── Logging ─────────────────────────────────────────────────────────────────
LOG_LEVEL=info
EOF

    print_ok "$([ "$LANG_MODE" = "zh" ] && echo ".env 配置已生成" || echo ".env configuration generated")"

    # 保存凭证到文件
    cat > "${INSTALL_DIR}/credentials.txt" << EOF
╔══════════════════════════════════════════════════════╗
║         PentAGI 访问凭证 / Access Credentials        ║
╠══════════════════════════════════════════════════════╣
║ Web URL:         http://localhost:${WEB_PORT}                ║
║ Admin User:      ${ADMIN_USER}                               ║
║ Admin Password:  ${ADMIN_PASSWORD}                           ║
╚══════════════════════════════════════════════════════╝
⚠️  请保存以上信息！ / Save this information!
EOF

    chmod 600 "${INSTALL_DIR}/credentials.txt"
    print_ok "$([ "$LANG_MODE" = "zh" ] && echo "访问凭证已保存到 ${INSTALL_DIR}/credentials.txt" || echo "Credentials saved to ${INSTALL_DIR}/credentials.txt")"
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 8: 下载并启动 PentAGI / Step 8: Download & Launch
# ─────────────────────────────────────────────────────────────────────────────
download_and_start() {
    print_step "$(t downloading)"
    print_separator

    cd "$INSTALL_DIR" || exit 1

    # 选择对应平台的安装包 URL
    INSTALLER_URL=""
    case "${OS_TYPE}-${ARCH}" in
        linux-x86_64)  INSTALLER_URL="$PENTAGI_INSTALLER_LINUX_AMD64" ;;
        linux-aarch64) INSTALLER_URL="$PENTAGI_INSTALLER_LINUX_ARM64" ;;
        macos-x86_64)  INSTALLER_URL="$PENTAGI_INSTALLER_MACOS_AMD64" ;;
        macos-arm64)   INSTALLER_URL="$PENTAGI_INSTALLER_MACOS_ARM64" ;;
        *)             INSTALLER_URL="$PENTAGI_INSTALLER_LINUX_AMD64" ;;
    esac

    # 下载
    if command -v curl &>/dev/null; then
        curl -fsSL --progress-bar "$INSTALLER_URL" -o installer.zip
    elif command -v wget &>/dev/null; then
        wget --show-progress -q "$INSTALLER_URL" -O installer.zip
    else
        print_error "$([ "$LANG_MODE" = "zh" ] && echo "需要 curl 或 wget" || echo "curl or wget required")"
        exit 1
    fi
    print_ok "$(t downloading) - OK"

    # 解压
    print_info "$(t extracting)"
    if command -v unzip &>/dev/null; then
        unzip -q installer.zip -d .
    else
        print_error "$([ "$LANG_MODE" = "zh" ] && echo "需要 unzip，正在安装..." || echo "unzip required, installing...")"
        if [[ "$OS_TYPE" == "linux" ]]; then
            sudo apt-get install -y unzip 2>/dev/null || \
            sudo yum install -y unzip 2>/dev/null || \
            sudo pacman -S --noconfirm unzip 2>/dev/null
        fi
        unzip -q installer.zip -d .
    fi
    chmod +x ./installer 2>/dev/null || true
    print_ok "$([ "$LANG_MODE" = "zh" ] && echo "解压完成" || echo "Extraction complete")"

    print_info "$(t launching)"
    echo ""

    # 启动官方安装向导（传入预配置的 .env）
    if [[ -f "./installer" ]]; then
        # 将 .env 复制到安装器期望的路径
        cp .env ../.env 2>/dev/null || true
        sudo ./installer 2>/dev/null || ./installer
    else
        # Fallback: 使用 docker compose 直接启动
        print_warn "$([ "$LANG_MODE" = "zh" ] && echo "安装器不可用，尝试 docker compose 启动..." || echo "Installer unavailable, trying docker compose...")"
        start_with_docker_compose
    fi
}

start_with_docker_compose() {
    COMPOSE_FILE="docker-compose.yml"

    cat > "$COMPOSE_FILE" << COMPOSEOF
version: '3.8'
services:
  app:
    image: vxcontrol/pentagi:latest
    ports:
      - "${WEB_PORT}:8080"
    env_file:
      - .env
    depends_on:
      - postgres
    restart: unless-stopped
  postgres:
    image: vxcontrol/pgvector:latest
    environment:
      POSTGRES_DB: pentagi
      POSTGRES_USER: pentagi
      POSTGRES_PASSWORD: ${DB_PASSWORD}
    volumes:
      - pgdata:/var/lib/postgresql/data
    restart: unless-stopped
volumes:
  pgdata:
COMPOSEOF

    print_info "$([ "$LANG_MODE" = "zh" ] && echo "拉取 Docker 镜像（首次较慢，约 2-5 分钟）..." || echo "Pulling Docker images (first time may take 2-5 mins)...")"
    $DOCKER_CMD compose pull &
    spinner $! "$([ "$LANG_MODE" = "zh" ] && echo "下载镜像中..." || echo "Pulling images...")"

    $DOCKER_CMD compose up -d
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 9: 健康检查 / Step 9: Health Check
# ─────────────────────────────────────────────────────────────────────────────
health_check() {
    print_step "$([ "$LANG_MODE" = "zh" ] && echo "检查服务状态..." || echo "Checking service health...")"
    print_separator

    local max_wait=120
    local waited=0
    local interval=5

    printf "  $([ "$LANG_MODE" = "zh" ] && echo "等待服务启动" || echo "Waiting for service") "
    while [[ $waited -lt $max_wait ]]; do
        if curl -sf "http://localhost:${WEB_PORT}/api/health" &>/dev/null 2>&1; then
            echo ""
            print_ok "$([ "$LANG_MODE" = "zh" ] && echo "服务已启动！" || echo "Service is up!")"
            return 0
        fi
        printf "."
        sleep $interval
        waited=$((waited + interval))
    done

    echo ""
    print_warn "$([ "$LANG_MODE" = "zh" ] && echo "服务启动超时，请检查 docker compose logs" || echo "Service startup timed out. Check: docker compose logs")"
}

# ─────────────────────────────────────────────────────────────────────────────
# 步骤 10: 完成提示 + 推广 / Step 10: Completion + Promo
# ─────────────────────────────────────────────────────────────────────────────
show_completion() {
    echo ""
    print_separator
    echo -e "${BOLD}${BRIGHT_GREEN}"
    cat << 'EOF'
  ╔════════════════════════════════════════════════════════╗
  ║          🎉 PentAGI 安装成功！ Installation Done!      ║
  ╚════════════════════════════════════════════════════════╝
EOF
    echo -e "${RESET}"

    echo -e "  ${BRIGHT_WHITE}$([ "$LANG_MODE" = "zh" ] && echo "访问地址" || echo "Access URL"):${RESET}  ${CYAN}http://localhost:${WEB_PORT}${RESET}"
    echo -e "  ${BRIGHT_WHITE}$([ "$LANG_MODE" = "zh" ] && echo "用户名" || echo "Username"):${RESET}     ${BRIGHT_WHITE}${ADMIN_USER}${RESET}"
    echo -e "  ${BRIGHT_WHITE}$([ "$LANG_MODE" = "zh" ] && echo "凭证文件" || echo "Credentials"):${RESET} ${CYAN}${INSTALL_DIR}/credentials.txt${RESET}"
    echo ""
    print_separator

    # 社群推广
    echo ""
    echo -e "  ${BOLD}${MAGENTA}╔══════════════════════════════════════════════════════╗${RESET}"
    if [ "$LANG_MODE" = "zh" ]; then
        echo -e "  ${BOLD}${MAGENTA}║  🔥 加入 PentAGI 中文社群                           ║${RESET}"
        echo -e "  ${MAGENTA}║                                                      ║${RESET}"
        echo -e "  ${MAGENTA}║  获取内容：                                          ║${RESET}"
        echo -e "  ${MAGENTA}║  ✅ Hack The Box / VulnHub 靶机实战案例              ║${RESET}"
        echo -e "  ${MAGENTA}║  ✅ 渗透测试 Prompt 模板库                           ║${RESET}"
        echo -e "  ${MAGENTA}║  ✅ 漏洞利用技巧 + AI 提效技巧                       ║${RESET}"
        echo -e "  ${MAGENTA}║  ✅ 专属云服务器/API 折扣码                          ║${RESET}"
        echo -e "  ${MAGENTA}║                                                      ║${RESET}"
        echo -e "  ${MAGENTA}║  📱 微信群: ${CYAN}${COMMUNITY_WECHAT}${MAGENTA}  ║${RESET}"
        echo -e "  ${MAGENTA}║  💬 TG 频道: ${CYAN}${COMMUNITY_TG}${MAGENTA}  ║${RESET}"
        echo -e "  ${MAGENTA}║                                                      ║${RESET}"
        echo -e "  ${MAGENTA}║  🎨 哩布哩布AI（AI绘图）: ${CYAN}${AFF_LIBLIB}${MAGENTA}  ║${RESET}"
    else
        echo -e "  ${BOLD}${MAGENTA}║  🔥 Join PentAGI Community                           ║${RESET}"
        echo -e "  ${MAGENTA}║                                                      ║${RESET}"
        echo -e "  ${MAGENTA}║  What you get:                                       ║${RESET}"
        echo -e "  ${MAGENTA}║  ✅ Hack The Box / VulnHub writeups with PentAGI     ║${RESET}"
        echo -e "  ${MAGENTA}║  ✅ Pentest Prompt template library                  ║${RESET}"
        echo -e "  ${MAGENTA}║  ✅ Exclusive VPS & API discount codes               ║${RESET}"
        echo -e "  ${MAGENTA}║                                                      ║${RESET}"
        echo -e "  ${MAGENTA}║  💬 Telegram: ${CYAN}${COMMUNITY_TG}${MAGENTA}  ║${RESET}"
    fi
    echo -e "  ${BOLD}${MAGENTA}╚══════════════════════════════════════════════════════╝${RESET}"

    echo ""
    echo -e "  ${DIM}$([ "$LANG_MODE" = "zh" ] && echo "⭐ 觉得好用？给个 Star 支持开源" || echo "⭐ Find it useful? Star the project!"): ${CYAN}${PENTAGI_REPO}${RESET}"
    echo -e "  ${DIM}$([ "$LANG_MODE" = "zh" ] && echo "📖 更多教程" || echo "📖 More tutorials"): ${CYAN}${MY_GITHUB}${RESET}"
    echo ""

    # 显示常用命令
    echo -e "  ${BOLD}$([ "$LANG_MODE" = "zh" ] && echo "常用命令" || echo "Quick Commands"):${RESET}"
    echo -e "  ${CYAN}  docker compose logs -f${RESET}              $([ "$LANG_MODE" = "zh" ] && echo "查看日志" || echo "View logs")"
    echo -e "  ${CYAN}  docker compose down${RESET}                 $([ "$LANG_MODE" = "zh" ] && echo "停止服务" || echo "Stop services")"
    echo -e "  ${CYAN}  docker compose up -d${RESET}                $([ "$LANG_MODE" = "zh" ] && echo "启动服务" || echo "Start services")"
    echo -e "  ${CYAN}  docker compose pull && docker compose up -d${RESET}  $([ "$LANG_MODE" = "zh" ] && echo "更新到最新版" || echo "Update to latest")"
    echo ""
    print_separator
    echo ""
}

# ─────────────────────────────────────────────────────────────────────────────
# 主流程 / Main Flow
# ─────────────────────────────────────────────────────────────────────────────
main() {
    clear
    print_banner
    select_language
    check_system
    check_docker
    select_llm_provider
    configure_security
    configure_search
    generate_env
    download_and_start
    health_check
    show_completion
}

# 入口
main "$@"
