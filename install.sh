#!/usr/bin/env bash

set -e

REPO="https://raw.githubusercontent.com/<YOUR_GITHUB_USERNAME>/dotfiles/main"

echo "🚀 Setting up Zsh..."

echo "📦 Updating packages..."
sudo apt update

echo "📦 Installing dependencies..."
sudo apt install -y \
    zsh \
    git \
    curl

echo "✨ Installing Oh My Zsh..."
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    RUNZSH=no CHSH=yes KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

echo "🔌 Installing plugins..."

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions \
        "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting \
        "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

echo "⚙️ Installing .zshrc..."
curl -fsSL "$REPO/server.zshrc" -o "$HOME/.zshrc"

echo "✅ Installation completed!"
echo ""
echo "Restart your terminal or run:"
echo ""
echo "exec zsh"
