#!/usr/bin/env bash

set -e

echo "Installing Homebrew..."

if ! command -v brew >/dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

brew bundle

if [ ! -d ~/.oh-my-zsh ]; then
    RUNZSH=no CHSH=no \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

if [ ! -d ~/powerlevel10k ]; then
    git clone --depth=1 \
      https://github.com/romkatv/powerlevel10k.git \
      ~/powerlevel10k
fi

echo "==> Install Docker"

if ! command -v docker >/dev/null; then
sudo apt install docker.io docker-compose-v2 -y

sudo usermod -aG docker $USER
fi

echo "=== Docker Installed ===="

cp .zshrc ~/.zshrc
cp .p10k.zsh ~/.p10k.zsh

echo "Done."