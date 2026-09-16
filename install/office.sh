#!/usr/bin/env bash
# Install portable dotfiles on Ubuntu/Debian without touching the desktop stack.
set -euo pipefail

if ! command -v apt-get >/dev/null 2>&1; then
  printf '%s\n' 'This installer supports Ubuntu/Debian systems only.' >&2
  exit 1
fi

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
backup_dir="$HOME/.config-backup/office-$(date +%Y%m%d-%H%M%S)"

required_packages=(
  bat btop curl fd-find fonts-jetbrains-mono fonts-noto-color-emoji fzf git htop
  jq kitty neovim ripgrep stow tmux tree xclip zoxide zsh
)
optional_packages=(duf dust eza fastfetch glow hexyl lazygit procs sqlite3 tldr yazi)

available_packages=()
for package in "${required_packages[@]}" "${optional_packages[@]}"; do
  if apt-cache show "$package" >/dev/null 2>&1; then
    available_packages+=("$package")
  else
    printf 'Skipping unavailable package: %s\n' "$package"
  fi
done

sudo apt-get update
sudo apt-get install -y "${available_packages[@]}"

# Ubuntu exposes these tools under distribution-specific names.
mkdir -p "$HOME/.local/bin"
ln -sf /usr/bin/batcat "$HOME/.local/bin/bat"
ln -sf /usr/bin/fdfind "$HOME/.local/bin/fd"

targets=(
  .config/btop .config/fastfetch .config/htop .config/kitty .config/nvim .config/tmux
  .config/yazi .config/zsh .gitconfig .p10k.zsh .zprofile .zshrc
)

for target in "${targets[@]}"; do
  path="$HOME/$target"
  if [[ -e "$path" || -L "$path" ]]; then
    mkdir -p "$backup_dir/$(dirname -- "$target")"
    mv -- "$path" "$backup_dir/$target"
  fi
done

cd "$repo_dir"
stow --target="$HOME" btop fastfetch git htop kitty nvim tmux yazi zsh

bash "$repo_dir/zsh/install-zsh.sh"

if [[ -d "$backup_dir" ]]; then
  printf 'Existing files backed up to %s\n' "$backup_dir"
fi
printf '%s\n' 'Office profile installed. Restart the terminal or run: exec zsh'
