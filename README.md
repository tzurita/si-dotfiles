# si-dotfiles

# 🐧 Dotfiles

A collection of configuration files for my Linux development environment, focused on a modular Zsh setup and a sleek terminal experience.

## 📂 Structure

The configuration is organized within `.config` to keep the `$HOME` directory clean and follows a modular approach for shell customization.

### 🐚 Zsh (`.config/zsh`)
My Zsh setup is broken down into numerical modules for easy maintenance:
* `00-init`: Core shell initialization and environment variables.
* `20-customization`: Visual tweaks and shell behavior.
* `25-aliases`: Productivity shortcuts and command overrides.
* `35-tomz-customizations`: Personal overrides and specific tool logic.
* `.zshrc`: The entry point that sources the above modules.

### 🎨 Prompt (`.config/ohmyposh`)
Powered by [Oh My Posh](https://ohmyposh.dev/) for a fast, informative, and themeable prompt.
* Uses `zen.toml` as the primary theme.
* Includes `colors.json` for consistent terminal pallettes.
* Backup configurations and alternative JSON themes (EDM115) stored for testing.

### 📝 Editor (`.config/nvim`)
* `init.lua`: A modern, Lua-based Neovim configuration focused on speed and LSP integration.

---

## 🚀 Installation

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/your-username/dotfiles.git](https://github.com/your-username/dotfiles.git) ~/dotfiles
