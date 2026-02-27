# everforest-moss-gold-wsl 🌲

[📘 查看中文说明](./READMEZH.md)

Sync your WSL terminal with the [Everforest Moss & Gold](https://github.com/Zhou-yukai/everforest-moss-gold) aesthetic. 

This repository contains a curated set of configurations designed to create a high-aesthetic and low-fatigue development environment, specifically optimized for **Machine Learning** and **Deep Learning** workflows.
![Terminal Preview](1.png)
![Terminal Preview](2.png)
![Terminal Preview](3.png)
![Terminal Preview](4.png)

---

## 🚀 What's Inside?


Based on the files in this repo, you can sync the following tools to the **Moss-Gold** palette:

- **Terminal Shell**
  - `.zshrc` and `env.sh` for a seamless, green-toned Zsh experience.

- **Terminal Emulator**
  - `terminalsettings.json` to align your Windows Terminal with the theme colors.

- **File Manager (Yazi)**
  - `yaziflavor.toml` optimized with green/gold icons for `.py` and `.ipynb` files.

- **System Monitors**
  - `btopinterface.ini` and `nvtopinterface.ini` to monitor CPU and GPU status during model training.

- **Git UI**
  - `lazygitconfig.yml` for a consistent version control interface in the CLI.

- **System Fetch**
  - `fastfetchconfig.jsonc` for a customized and beautiful terminal landing page.

---

## 🛠️ Installation

### 1. Clone the repository

```bash
git clone https://github.com/Zhou-yukai/everforest-moss-gold-wsl.git
cd everforest-moss-gold-wsl
```

### 2. Apply configurations

Copy the files to their respective configuration paths.  
**Note:** It is highly recommended to back up your existing configurations before overwriting them.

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

## 🎨 Preview

Created by **[Zhou-yukai](https://github.com/Zhou-yukai)**.  
Part of the **Everforest Moss & Gold** ecosystem.