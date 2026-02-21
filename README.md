<div align="center">

# 🛡️ PentAGI 一键安装脚本 / One-Click Installer

**全自动 AI 渗透测试系统，一行命令完成部署**  
**Fully Autonomous AI Penetration Testing — Deploy in One Command**

[![GitHub Stars](https://img.shields.io/github/stars/ryantryor/IPSentry?style=for-the-badge&color=yellow)](https://github.com/ryantryor/IPSentry/stargazers)
[![License](https://img.shields.io/badge/license-MIT-blue?style=for-the-badge)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20macOS-brightgreen?style=for-the-badge)](https://github.com/ryantryor/IPSentry)
[![Powered by](https://img.shields.io/badge/Powered%20by-PentAGI-purple?style=for-the-badge)](https://github.com/vxcontrol/pentagi)

<br>

> ⚠️ **仅供授权安全测试使用 / For authorized security testing only**  
> 请确保在合法环境下使用本工具 / Use this tool only in legal environments

</div>

---

## ⚡ 快速安装 / Quick Install

```bash
# Linux / macOS 一行安装 / One-line install
bash <(curl -fsSL https://raw.githubusercontent.com/ryantryor/IPSentry/main/install-pentagi.sh)
```

或者手动下载 / Or manually:

```bash
git clone https://github.com/ryantryor/IPSentry.git
cd IPSentry
chmod +x install-pentagi.sh
./install-pentagi.sh
```

---

## 🎯 什么是 PentAGI？ / What is PentAGI?

[PentAGI](https://github.com/vxcontrol/pentagi) 是一个**全自动 AI 渗透测试系统**，能够自主规划并执行渗透测试任务。

| 功能 / Feature | 说明 / Description |
|--------------|------------------|
| 🤖 **全自动测试** | AI 自主决策，无需人工干预 |
| 🔬 **20+ 安全工具** | nmap、metasploit、sqlmap 等内置集成 |
| 🧠 **智能记忆系统** | 记录成功方法，持续优化测试策略 |
| 📊 **可视化报告** | 自动生成漏洞报告和利用指南 |
| 🐳 **Docker 隔离** | 完全沙盒化，安全无污染 |
| 🤖 **多 LLM 支持** | DeepSeek / OpenAI / Claude / Gemini / Ollama |
| 📱 **现代 Web UI** | 浏览器直接管理，无需命令行 |

---

## 🚀 脚本功能 / Installer Features

本脚本在官方安装器基础上**大幅增强**：

- ✅ **系统自动检测** — CPU / 内存 / 磁盘 / OS 自动识别
- ✅ **Docker 自动安装** — 未安装时自动通过官方脚本部署
- ✅ **交互式 LLM 选择** — 9 种 AI 模型提供商，含中文推荐
- ✅ **.env 自动生成** — 自动生成安全密钥和配置文件
- ✅ **搜索引擎配置** — DuckDuckGo / Tavily / Searxng 可选
- ✅ **健康检查** — 自动验证服务是否成功启动
- ✅ **彩色交互界面** — 进度条、spinner 动画
- ✅ **中英文双语** — 启动时选择语言

---

## 💻 系统要求 / System Requirements

| 项目 | 最低要求 | 推荐配置 |
|------|---------|---------|
| CPU | 2 核 | 4 核+ |
| 内存 | 4 GB | 8 GB+ |
| 磁盘 | 20 GB | 40 GB+ |
| 系统 | Linux / macOS | Ubuntu 22.04 / Debian 12 |
| 网络 | 需要访问互联网 | — |

> 💡 **没有服务器？推荐以下平台：**

### 🌍 国际 VPS（信用卡付款）

| 平台 | 特点 | 链接 |
|------|------|------|
| **RackNerd** | 年付最低 $15，高性价比 | [立即购买 →](https://my.racknerd.com/aff.php?aff=18441) |
| **RunPod** | GPU 云，按需计费，适合 AI 任务 | [立即购买 →](https://runpod.io?ref=ut0jez4s) |
| **搬瓦工 BandwagonHost** | 稳定可靠，中国访问速度好 | [立即购买 →](https://bandwagonhost.com/aff.php?aff=80854) |

### 🇨🇳 国内云服务器（支付宝/微信）

| 平台 | 特点 | 链接 |
|------|------|------|
| **阿里云** | 新用户立享 10% 折扣 | [领取优惠 →](https://www.aliyun.com/minisite/goods?userCode=tdk43jyw) |
| **腾讯云** | 新用户特惠，轻量应用服务器 | [领取优惠 →](https://curl.qcloud.com/7EQPRMGF) |

---

## 🤖 支持的 AI 模型 / Supported LLM Providers

| # | 提供商 | 推荐模型 | 性价比 | 获取方式 |
|---|--------|---------|--------|---------|
| 1 | **DeepSeek** 🔥 | deepseek-reasoner | ⭐⭐⭐⭐⭐ | [platform.deepseek.com](https://platform.deepseek.com) |
| 2 | **OpenRouter** | claude-3.5-sonnet | ⭐⭐⭐⭐ | [openrouter.ai](https://openrouter.ai) |
| 3 | **硅基流动** 🎁 | DeepSeek-R1 | ⭐⭐⭐⭐ | [免费注册领额度 →](https://cloud.siliconflow.cn/i/4KTG0495) |
| 4 | **Moonshot Kimi** | moonshot-v1-32k | ⭐⭐⭐ | [platform.moonshot.cn](https://platform.moonshot.cn) |
| 5 | **OpenAI** | gpt-4o | ⭐⭐⭐ | [platform.openai.com](https://platform.openai.com) |
| 6 | **Anthropic Claude** | claude-3-5-sonnet | ⭐⭐⭐ | [console.anthropic.com](https://console.anthropic.com) |
| 7 | **Google Gemini** | gemini-2.0-flash | ⭐⭐⭐ | [aistudio.google.com](https://aistudio.google.com) |
| 8 | **Ollama（本地）** | llama3.2 | ⭐⭐ | [ollama.com](https://ollama.com) |

> 🎁 **推荐：硅基流动** — 通过[邀请链接](https://cloud.siliconflow.cn/i/4KTG0495)注册，立得 **14元额度 + 2000万 Token**，可运行 DeepSeek-R1 等顶级模型！

---

## 📖 使用场景 / Use Cases

```
✅ 合法使用场景 / Legal Use Cases
├── 🎯 CTF 比赛靶机（Hack The Box / VulnHub / TryHackMe）
├── 🏠 自己的服务器和内网环境安全审计
├── 🔍 漏洞赏金计划（Bug Bounty）授权范围内
├── 🏢 企业内部渗透测试（持有授权书）
└── 🎓 安全学习和研究环境

❌ 禁止使用 / Prohibited
└── 对未经授权的第三方系统进行任何测试
```

---

## 📸 界面截图 / Screenshots

> PentAGI Web UI — 在浏览器中管理 AI 渗透测试任务

访问 [pentagi.com](https://pentagi.com) 查看演示视频和更多截图。

---

## 🔧 安装后常用命令 / Post-Install Commands

```bash
# 查看运行状态
docker compose logs -f

# 停止服务
docker compose down

# 重新启动
docker compose up -d

# 更新到最新版本
docker compose pull && docker compose up -d

# 查看访问凭证
cat pentagi/credentials.txt
```

---

## 🤝 推荐资源 / Recommended Resources

| 资源 | 说明 |
|------|------|
| 🎨 [哩布哩布AI](https://www.liblib.art/viphome?referralCode=sW2nzHV5) | 国内最大 AI 绘图平台，海量模型下载 |
| 🖥️ [硅基流动](https://cloud.siliconflow.cn/i/4KTG0495) | 国内高性价比 LLM API，支持 DeepSeek / Qwen |
| 🎮 [Hack The Box](https://www.hackthebox.com) | 全球最大 CTF 靶机平台，配合 PentAGI 练习 |
| 📚 [PentAGI 官方文档](https://github.com/vxcontrol/pentagi) | 原项目文档和高级配置 |

---

## ❓ 常见问题 / FAQ

<details>
<summary><b>Q: Docker 安装失败怎么办？</b></summary>

脚本会自动通过官方脚本安装 Docker。若失败，请手动执行：
```bash
curl -fsSL https://get.docker.com | sh
sudo systemctl enable docker --now
sudo usermod -aG docker $USER
```
</details>

<details>
<summary><b>Q: 内存不足 4GB 可以运行吗？</b></summary>

4GB 是最低推荐配置。低于此配置可能导致模型响应缓慢或 OOM。建议使用 [RackNerd](https://my.racknerd.com/aff.php?aff=18441) 等性价比 VPS。
</details>

<details>
<summary><b>Q: 国内用户推荐哪个 LLM？</b></summary>

推荐 **硅基流动 SiliconFlow**，[点此注册](https://cloud.siliconflow.cn/i/4KTG0495) 可得 **14元+2000万Token** 免费额度，使用 DeepSeek-R1 驱动渗透测试效果极佳。
</details>

<details>
<summary><b>Q: 支持 Windows 吗？</b></summary>

本脚本支持 Linux 和 macOS。Windows 用户请使用 WSL2 或直接下载 [PentAGI 官方 Windows 安装器](https://pentagi.com/downloads/windows/amd64/installer-latest.zip)。
</details>

<details>
<summary><b>Q: 如何在 Hack The Box 上使用？</b></summary>

1. 连接 HTB VPN
2. 启动 PentAGI，在任务描述中输入目标 IP 和测试目标
3. AI 会自动执行信息收集 → 漏洞扫描 → 利用 → 提权全流程
</details>

---

## ⭐ 支持项目 / Support

如果这个脚本帮助了你：

- ⭐ **给个 Star** 让更多人发现这个工具
- 🐛 **提交 Issue** 报告问题或建议功能  
- 🔀 **PR 欢迎** 贡献改进和新功能

---

<div align="center">

**[⬆ 回到顶部](#️-pentagi-一键安装脚本--one-click-installer)**

Made with ❤️ by [ryantryor](https://github.com/ryantryor) | Powered by [PentAGI](https://github.com/vxcontrol/pentagi)

*本工具仅用于合法授权的安全测试 / For legal and authorized security testing only*

</div>
