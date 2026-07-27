# Dotfiles

Quickly set up Zsh with Oh My Zsh, custom plugins, and server configuration across any Linux or Unix environment.

---

## 🚀 Quick Installation

Run the following command on any Linux or Unix system (Ubuntu, Debian, Fedora, Arch, Alpine, macOS, etc.):

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/amitkys/dotfiles/main/install.sh)
```

After the installation completes, restart your shell:

```bash
exec zsh
```

---

## 🔒 Safety & Configuration Preservation

`install.sh` is designed to be completely safe to run on existing systems:

- **Preserves Existing Configurations**: Existing tools and environment setups (like Bun, Node.js, NVM, custom aliases, and exports in `~/.zshrc`) are **never overwritten or deleted**.
- **Automatic Backup**: A timestamped backup (`~/.zshrc.backup.YYYYMMDDHHMMSS`) is automatically created before any changes are made.
- **Safe Plugin Merging**: Oh My Zsh plugins (`zsh-autosuggestions`, `zsh-syntax-highlighting`) are prepended into the existing `plugins=(...)` array without erasing pre-existing plugins.
- **Cross-Platform Compatibility**: Automatically detects and uses installed package managers (`apt`, `dnf`, `yum`, `pacman`, `apk`, `brew`, `zypper`). Skips package installation if tools (`zsh`, `git`, `curl`) are already installed.

---

## ⚙️ Customizing the Installer

### Adding New System Packages

To auto-install additional system tools (e.g., `tmux`, `htop`), edit the `PACKAGES` array in `install.sh`:

```bash
PACKAGES=(
  zsh
  git
  curl
  tmux
  htop
)
```

### Adding New Oh My Zsh Plugins

1. List the plugin name in the `OH_MY_ZSH_PLUGINS` array in `install.sh`:
   ```bash
   OH_MY_ZSH_PLUGINS=(
     zsh-autosuggestions
     zsh-syntax-highlighting
     zsh-completions
   )
   ```

2. If it's a **third-party plugin** requiring a Git repository download, add its repo URL to the `case` statement in `install.sh`:
   ```bash
   case "$plugin" in
       zsh-autosuggestions)
           repo="https://github.com/zsh-users/zsh-autosuggestions"
           ;;
       zsh-syntax-highlighting)
           repo="https://github.com/zsh-users/zsh-syntax-highlighting"
           ;;
       zsh-completions)
           repo="https://github.com/zsh-users/zsh-completions"
           ;;
   esac
   ```

   *(Note: For built-in Oh My Zsh plugins like `docker` or `sudo`, no repo mapping is needed).*

---

## 🛠 Included Server Configuration (`server.zsh`)

The script links `~/.config/zsh/server.zsh` to your `.zshrc`. It includes keybindings and aliases:

- **Git Aliases**: `gs` (status), `ga` (add), `gc` (commit), `gp` (pull), `gpush` (push)
- **Directory Aliases**: `..`, `...`, `ll` (`ls -lah`), `la` (`ls -A`)
- **Keybindings**: Tab key and Right Arrow for autosuggestion completion, `Ctrl+H` for word deletion.
