# Neovim & Shell Configuration

Custom Neovim configuration featuring **Lazy.nvim**, **Telescope**, **Neogit**, and **Rose Pine**, along with shell enhancements (**ble.sh**).

---

## 🛠️ System Prerequisites & Shell Tools

### 1. Ripgrep (`rg`)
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

### 2. ble.sh (Bash Line Editor)
[`ble.sh`](https://github.com/akinomyoga/ble.sh) is a command line editor for Bash that adds syntax highlighting, auto-suggestions, vim keybindings, and rich completions to your terminal.

#### Installation & Setup Instructions

* **Install from source**:
  ```bash
  git clone --recursive --depth 1 https://github.com/akinomyoga/ble.sh.git /tmp/ble.sh
  make -C /tmp/ble.sh install PREFIX=~/.local
  ```

* **Enable in `~/.bashrc`**:
  Add the following lines to your `~/.bashrc`:

  *Top of `~/.bashrc` (after interactive check)*:
  ```bash
  [[ $- == *i* ]] && source ~/.local/share/blesh/ble.sh --noattach
  ```

  *Bottom of `~/.bashrc`*:
  ```bash
  [[ ${BLE_VERSION-} ]] && ble-attach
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
