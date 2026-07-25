#!/usr/bin/env bash

set -e

echo "🚀 Setting up server..."

########################################
# Configuration
########################################

PACKAGES=(
  zsh
  git
  curl
)

OH_MY_ZSH_PLUGINS=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

DOTFILES_REPO="https://raw.githubusercontent.com/amitkys/dotfiles/main"

########################################
# Install packages
########################################

sudo apt update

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

########################################
# Install Oh My Zsh
########################################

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

########################################
# Install plugins
########################################

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

for plugin in "${OH_MY_ZSH_PLUGINS[@]}"; do

    case "$plugin" in

        zsh-autosuggestions)
            repo="https://github.com/zsh-users/zsh-autosuggestions"
            ;;

        zsh-syntax-highlighting)
            repo="https://github.com/zsh-users/zsh-syntax-highlighting"
            ;;

        *)
            continue
            ;;

    esac

    if [ -d "$ZSH_CUSTOM/plugins/$plugin" ]; then
        echo "✔ $plugin already installed"
    else
        echo "📦 Installing $plugin..."
        git clone "$repo" "$ZSH_CUSTOM/plugins/$plugin"
    fi

done

########################################
# Ensure .zshrc exists
########################################

if [ ! -f "$HOME/.zshrc" ]; then
    cp "$HOME/.oh-my-zsh/templates/zshrc.zsh-template" "$HOME/.zshrc"
fi

########################################
# Configure plugin list
########################################

PLUGIN_BLOCK="plugins=("

for plugin in "${OH_MY_ZSH_PLUGINS[@]}"; do
    PLUGIN_BLOCK="${PLUGIN_BLOCK}\n  ${plugin}"
done

PLUGIN_BLOCK="${PLUGIN_BLOCK}\n)"

perl -0777 -i -pe \
"s/plugins=\(.*?\)/$PLUGIN_BLOCK/s" \
"$HOME/.zshrc"

########################################
# Install custom config
########################################

mkdir -p "$HOME/.config/zsh"

echo "⚙️ Installing server.zsh..."

curl -fsSL \
"$DOTFILES_REPO/server.zsh" \
-o "$HOME/.config/zsh/server.zsh"

########################################
# Ensure server.zsh is sourced
########################################

SOURCE_LINE='[ -f "$HOME/.config/zsh/server.zsh" ] && source "$HOME/.config/zsh/server.zsh"'

grep -qxF "$SOURCE_LINE" "$HOME/.zshrc" || {
    echo "" >> "$HOME/.zshrc"
    echo "$SOURCE_LINE" >> "$HOME/.zshrc"
}

echo
echo "✅ Setup completed!"
echo
echo "Run:"
echo "    exec zsh"