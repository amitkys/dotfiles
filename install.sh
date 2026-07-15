#!/usr/bin/env bash

set -e

echo "🚀 Setting up server..."

# Update package index
sudo apt update

# Install packages only if missing
PACKAGES=(zsh git curl)

for pkg in "${PACKAGES[@]}"; do
    if dpkg -s "$pkg" >/dev/null 2>&1; then
        echo "✔ $pkg already installed"
    else
        echo "📦 Installing $pkg..."
        sudo apt install -y "$pkg"

        if dpkg -s "$pkg" >/dev/null 2>&1; then
            echo "✔ $pkg installed successfully"
        else
            echo "❌ Failed to install $pkg"
            exit 1
        fi
    fi
done

# Install Oh My Zsh
if [ -d "$HOME/.oh-my-zsh" ]; then
    echo "✔ Oh My Zsh already installed"
else
    echo "✨ Installing Oh My Zsh..."
    RUNZSH=no CHSH=yes KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

    [ -d "$HOME/.oh-my-zsh" ] || {
        echo "❌ Oh My Zsh installation failed"
        exit 1
    }
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# Install zsh-autosuggestions
if [ -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    echo "✔ zsh-autosuggestions already installed"
else
    git clone https://github.com/zsh-users/zsh-autosuggestions \
        "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

# Install zsh-syntax-highlighting
if [ -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    echo "✔ zsh-syntax-highlighting already installed"
else
    git clone https://github.com/zsh-users/zsh-syntax-highlighting \
        "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# Download zshrc
echo "⚙️ Installing server.zshrc..."
curl -fsSL \
https://raw.githubusercontent.com/amitkys/dotfiles/main/server.zshrc \
-o "$HOME/.zshrc"

echo
echo "✅ Setup completed!"
echo "Run: exec zsh"
