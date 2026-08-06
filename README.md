# 🚀 Dotfiles

My personal development environment powered by **Homebrew**, **Oh My Zsh**, **Powerlevel10k**, and modern CLI tools.

The goal of this repository is to make a fresh Linux or macOS machine ready for development within minutes.

---

## ✨ Features

- 📦 Homebrew package management
- 🐚 Oh My Zsh + Powerlevel10k
- ⚡ Modern CLI tools
  - eza
  - bat
  - ripgrep
  - fd
  - btop
  - fastfetch
  - jq
  - lazydocker
  - mise
- 🐳 Docker aliases
- 🌿 Git aliases
- 🌐 Networking utilities
- 🔧 Custom shell functions
- ♻️ Reproducible development environment

---

## 📂 Repository Structure

```text
.
├── Brewfile
├── install.sh
├── .zshrc
├── .p10k.zsh
├── zsh/
│   ├── aliases.zsh
│   ├── docker.zsh
│   ├── git.zsh
│   ├── network.zsh
│   ├── system.zsh
│   └── functions.zsh
└── README.md
```

---

## 🚀 Installation

Clone the repository

```bash
git clone https://github.com/<username>/dotfiles.git
cd dotfiles
```

Run the bootstrap script

```bash
chmod +x install.sh
./install.sh
```

The script will:

- Install Homebrew (if needed)
- Install packages from `Brewfile`
- Install Oh My Zsh
- Install Powerlevel10k
- Configure Zsh
- Copy shell configuration
- Set Zsh as the default shell

---

## 📦 Package Management

Install all packages

```bash
brew bundle
```

Update packages

```bash
brew update
brew upgrade
brew cleanup
```

Generate a new `Brewfile`

```bash
brew bundle dump --force
```

---

## 🛠 Useful Commands

Reload Zsh

```bash
reload
```

List listening ports

```bash
ports
```

Kill a process by port

```bash
killport 3000
```

Docker

```bash
dps
dcu
dcd
ld
```

Git

```bash
gs
gaa
gcm "message"
gp
```

---

## 📋 Requirements

- Ubuntu 24.04+ (recommended)
- Debian-based distributions
- macOS (with Homebrew)

---

## 🔄 Updating

Pull the latest changes

```bash
git pull
```

Reinstall packages if needed

```bash
brew bundle
```

Reload Zsh

```bash
reload
```

---

## 📄 License

MIT