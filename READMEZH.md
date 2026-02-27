# everforest-moss-gold-wsl 🌲 

让你的 WSL 终端与 [Everforest Moss & Gold](https://github.com/Zhou-yukai/everforest-moss-gold) 美学完美同步。

这个仓库提供了一套经过精心打磨的配置文件，旨在打造一个**高颜值、低疲劳度**的开发环境，特别为 **机器学习（ML）** 和 **深度学习（DL）** 工作流进行优化。
![Terminal Preview](1.png)
![Terminal Preview](2.png)
![Terminal Preview](3.png)
![Terminal Preview](4.png)

---

## 🚀 功能概览

基于本仓库中的配置文件，你可以将以下工具同步到 **“Moss-Gold” 绿金配色方案**：

- **终端 Shell**
  - 使用 `.zshrc` 和 `env.sh` 打造舒适的 Everforest 绿调 Zsh 体验。

- **终端模拟器**
  - 通过 `terminalsettings.json` 将 Windows Terminal 的配色同步为 Moss-Gold 主题。

- **文件管理器（Yazi）**
  - 使用 `yaziflavor.toml`，为 `.py` 和 `.ipynb` 文件提供更突出、更清晰的绿金图标样式。

- **系统监控**
  - `btopinterface.ini` 与 `nvtopinterface.ini` 用于在模型训练时监控 CPU 与 GPU 状态。

- **Git TUI（Lazygit）**
  - `lazygitconfig.yml` 提供统一、舒适的命令行版本控制界面主题。

- **系统信息展示（Fastfetch）**
  - `fastfetchconfig.jsonc` 为你的终端登录界面提供美观的系统信息展示页面。

---

## 🛠️ 安装步骤

### 1. 克隆仓库

```bash
git clone https://github.com/Zhou-yukai/everforest-moss-gold-wsl.git
cd everforest-moss-gold-wsl
```

### 2. 应用配置文件

将本仓库中的配置文件复制到对应的系统配置路径。  
**注意：强烈建议在覆盖原有配置前，先备份你当前正在使用的配置文件。**

```bash
# Zsh
cp .zshrc ~/.zshrc

# Yazi
mkdir -p ~/.config/yazi/flavors/ && cp yaziflavor.toml ~/.config/yazi/flavors/theme.toml

# Btop
mkdir -p ~/.config/btop/ && cp btopinterface.ini ~/.config/btop/btop.conf

# Nvtop
mkdir -p ~/.config/nvtop/ && cp nvtopinterface.ini ~/.config/nvtop/config.ini

# Lazygit
mkdir -p ~/.config/lazygit/ && cp lazygitconfig.yml ~/.config/lazygit/config.yml
```

---

## 🎨 预览 & 说明

本主题由 **[Zhou-yukai](https://github.com/Zhou-yukai)** 创建，  
是 **Everforest Moss & Gold** 生态的一部分，  
旨在为深度学习与日常开发提供一个既优雅又护眼的终端工作环境。