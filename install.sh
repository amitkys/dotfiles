#!/usr/bin/env bash

set -e

echo "🚀 Setting up dotfiles configuration..."

########################################
# Configuration
########################################

PACKAGES=(
  zsh
  git
  curl
)

OH_MY_ZSH_PLUGINS=(
  zsh-autosuggestions
  zsh-syntax-highlighting
)

DOTFILES_REPO="https://raw.githubusercontent.com/amitkys/dotfiles/main"

########################################
# Helper Functions
########################################

has_cmd() {
    command -v "$1" >/dev/null 2>&1
}

# Determine sudo helper
SUDO=""
if [ "$(id -u)" -ne 0 ]; then
    if has_cmd sudo; then
        SUDO="sudo"
    fi
fi

########################################
# Install missing packages across OS
########################################

install_packages() {
    local missing=()
    for pkg in "${PACKAGES[@]}"; do
        if ! has_cmd "$pkg"; then
            missing+=("$pkg")
        fi
    done

    if [ ${#missing[@]} -eq 0 ]; then
        echo "✔ All required packages (${PACKAGES[*]}) are already installed."
        return 0
    fi

    echo "📦 Missing packages: ${missing[*]}"
    echo "📦 Attempting to install missing packages..."

    if has_cmd apt-get; then
        $SUDO apt-get update -qq
        $SUDO apt-get install -y "${missing[@]}"
    elif has_cmd dnf; then
        $SUDO dnf install -y "${missing[@]}"
    elif has_cmd yum; then
        $SUDO yum install -y "${missing[@]}"
    elif has_cmd pacman; then
        $SUDO pacman -Sy --noconfirm "${missing[@]}"
    elif has_cmd apk; then
        $SUDO apk add --no-cache "${missing[@]}"
    elif has_cmd brew; then
        brew install "${missing[@]}"
    elif has_cmd zypper; then
        $SUDO zypper install -y "${missing[@]}"
    else
        echo "⚠️ Warning: No supported package manager found (apt, dnf, yum, pacman, apk, brew, zypper)."
        echo "Please install missing packages manually: ${missing[*]}"
    fi
}

install_packages

########################################
# Install Oh My Zsh
########################################

if [ -d "$HOME/.oh-my-zsh" ]; then
    echo "✔ Oh My Zsh already installed"
else
    echo "✨ Installing Oh My Zsh..."

    # KEEP_ZSHRC=yes preserves existing .zshrc without overwriting or renaming it
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" || {
        echo "❌ Oh My Zsh installation failed"
        exit 1
    }

    [ -d "$HOME/.oh-my-zsh" ] || {
        echo "❌ Oh My Zsh installation directory missing"
        exit 1
    }
fi

########################################
# Change default shell to Zsh if needed
########################################

if [ -n "$SHELL" ] && [ "$(basename "$SHELL")" != "zsh" ]; then
    ZSH_PATH="$(command -v zsh 2>/dev/null || true)"
    if [ -n "$ZSH_PATH" ]; then
        echo "🐚 Changing default shell to zsh ($ZSH_PATH)..."
        if [ "$(id -u)" -eq 0 ]; then
            chsh -s "$ZSH_PATH" "$USER" 2>/dev/null || true
        elif [ -n "$SUDO" ]; then
            $SUDO chsh -s "$ZSH_PATH" "$USER" 2>/dev/null || chsh -s "$ZSH_PATH" 2>/dev/null || true
        else
            chsh -s "$ZSH_PATH" 2>/dev/null || true
        fi
    fi
fi

########################################
# Install Oh My Zsh Plugins
########################################

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
mkdir -p "$ZSH_CUSTOM/plugins"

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
        echo "✔ Plugin $plugin already installed"
    else
        echo "📦 Installing plugin $plugin..."
        git clone "$repo" "$ZSH_CUSTOM/plugins/$plugin"
    fi
done

########################################
# Safe .zshrc Setup & Plugin Configuration
########################################

ZSHRC="$HOME/.zshrc"

if [ ! -f "$ZSHRC" ]; then
    echo "📄 Creating new .zshrc..."
    if [ -f "$HOME/.oh-my-zsh/templates/zshrc.zsh-template" ]; then
        cp "$HOME/.oh-my-zsh/templates/zshrc.zsh-template" "$ZSHRC"
    else
        cat << 'EOF' > "$ZSHRC"
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh
EOF
    fi
else
    # Create backup before modifying existing .zshrc
    BACKUP_FILE="$HOME/.zshrc.backup.$(date +%Y%m%d%H%M%S)"
    cp "$ZSHRC" "$BACKUP_FILE"
    echo "💾 Preserving existing .zshrc (backup saved at $BACKUP_FILE)"
fi

# Ensure Oh My Zsh header exists in .zshrc if missing
if ! grep -q "oh-my-zsh.sh" "$ZSHRC"; then
    echo "⚙️ Adding Oh My Zsh initialization to .zshrc..."
    TEMP_ZSHRC="$(mktemp)"
    cat << 'EOF' > "$TEMP_ZSHRC"
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh

EOF
    cat "$ZSHRC" >> "$TEMP_ZSHRC"
    mv "$TEMP_ZSHRC" "$ZSHRC"
fi

# Safely add missing plugins into plugins=(...) without deleting existing plugins (like node, bun, nvm, etc.)
if grep -q "plugins=(" "$ZSHRC"; then
    for plugin in "${OH_MY_ZSH_PLUGINS[@]}"; do
        if ! grep -q "$plugin" "$ZSHRC"; then
            echo "➕ Adding '$plugin' to plugins array in .zshrc..."
            awk -v p="$plugin" '{
                if (!found && sub(/plugins=\(/, "plugins=(" p " ")) {
                    found=1
                }
                print
            }' "$ZSHRC" > "$ZSHRC.tmp" && mv "$ZSHRC.tmp" "$ZSHRC"
        fi
    done
fi

########################################
# Install custom config (server.zsh)
########################################

mkdir -p "$HOME/.config/zsh"

SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/server.zsh" ]; then
    echo "⚙️ Installing server.zsh from local directory..."
    cp "$SCRIPT_DIR/server.zsh" "$HOME/.config/zsh/server.zsh"
else
    echo "⚙️ Downloading server.zsh from remote repository..."
    curl -fsSL "$DOTFILES_REPO/server.zsh" -o "$HOME/.config/zsh/server.zsh" || {
        echo "⚠️ Warning: Failed to download server.zsh"
    }
fi

########################################
# Ensure server.zsh is sourced in .zshrc
########################################

SOURCE_LINE='[ -f "$HOME/.config/zsh/server.zsh" ] && source "$HOME/.config/zsh/server.zsh"'

if ! grep -q "server.zsh" "$ZSHRC"; then
    echo "🔗 Linking server.zsh in .zshrc..."
    echo "" >> "$ZSHRC"
    echo "# Custom dotfiles configuration" >> "$ZSHRC"
    echo "$SOURCE_LINE" >> "$ZSHRC"
fi

echo
echo "✅ Dotfiles setup completed successfully!"
echo
echo "To apply changes, run:"
echo "    exec zsh"