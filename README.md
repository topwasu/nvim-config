# Neovim Configuration

Custom Neovim configuration featuring **Lazy.nvim**, **Telescope**, **Neogit**, and **Rose Pine**.

## 🛠️ System Prerequisites

### Ripgrep (`rg`)
Telescope's `live_grep` feature requires [`ripgrep`](https://github.com/BurntSushi/ripgrep) to be installed on your system PATH.

#### Installation Instructions

* **Linux (User-local / No Root)**:
  ```bash
  mkdir -p ~/.local/bin
  curl -sSL https://github.com/BurntSushi/ripgrep/releases/download/14.1.0/ripgrep-14.1.0-x86_64-unknown-linux-musl.tar.gz | tar -xz -C /tmp
  cp /tmp/ripgrep-14.1.0-x86_64-unknown-linux-musl/rg ~/.local/bin/
  chmod +x ~/.local/bin/rg
  ```

* **Ubuntu / Debian (with sudo)**:
  ```bash
  sudo apt install ripgrep
  ```

* **macOS**:
  ```bash
  brew install ripgrep
  ```

* **Arch Linux**:
  ```bash
  sudo pacman -S ripgrep
  ```

---

## ⌨️ Keymaps

### Telescope
- `<leader>ff` — Find files
- `<leader>fg` — Live grep (requires `ripgrep`)
- `<leader>fb` — Switch buffers
- `<leader>fh` — Search help tags

### Neogit
- `<leader>gs` — Open Neogit status interface
