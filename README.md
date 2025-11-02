# Mac Studio M4 Max Development Environment Setup

Complete development environment setup script optimized for Apple Silicon (ARM64) architecture.

## Quick Start

1. **Make the script executable:**
   ```bash
   chmod +x setup.sh
   ```

2. **Run the setup script:**
   ```bash
   ./setup.sh
   ```

3. **Follow the interactive prompts** to customize your installation.

## What This Script Installs

### Core Essentials
- ✅ Xcode Command Line Tools
- ✅ Homebrew (package manager)
- ✅ Git, curl, wget, and other CLI utilities
- ✅ SSH key generation and setup

### Development Tools
- ✅ **Node.js** via nvm (Node Version Manager)
- ✅ **Python** via pyenv (Python Version Manager)
- ✅ **Go** (optional)
- ✅ **Rust** (optional)
- ✅ **Java** via SDKMAN (optional)

### Editors & Terminal
- ✅ Visual Studio Code
- ✅ iTerm2 (enhanced terminal)
- ✅ Nerd Fonts (JetBrains Mono, Fira Code)

### Databases (Optional)
- ✅ PostgreSQL
- ✅ Redis
- ✅ MySQL
- ✅ MongoDB

### Containerization
- ✅ Docker Desktop

### Terminal Enhancement
- ✅ Starship (modern, fast prompt)
- ✅ Additional tools: `gh`, `act`, `watchman`, `neofetch`

## M4 Max Optimizations

This setup is specifically optimized for:
- **ARM64 architecture** - All packages use native Apple Silicon versions
- **Performance** - Takes advantage of M4 Max's powerful cores
- **Compatibility** - Modern tooling that fully supports Apple Silicon

## Manual Installation Steps

If you prefer to install manually, here's what each step does:

### 1. Xcode Command Line Tools
```bash
xcode-select --install
```

### 2. Homebrew
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

After installation, add Homebrew to your PATH:
```bash
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### 3. Core Tools
```bash
brew install git wget curl gnupg jq tree ripgrep fd bat zoxide
```

### 4. Git Configuration
```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
```

### 5. SSH Keys
```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub | pbcopy  # Copies to clipboard
```

### 6. Node.js (via nvm)
```bash
brew install nvm
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
nvm install --lts
nvm use --default --lts
```

### 7. Python (via pyenv)
```bash
brew install pyenv pipx
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
pyenv install 3.12.6
pyenv global 3.12.6
```

## Post-Installation

### Restart Your Terminal
After running the script, restart your terminal or run:
```bash
source ~/.zshrc
```

### Verify Installations
```bash
# Check versions
git --version
brew --version
node -v && npm -v
python --version
go version  # if installed
rustc --version  # if installed
docker --version  # if installed
```

### Start Services
```bash
# PostgreSQL
brew services start postgresql@17

# Redis
brew services start redis

# MySQL
brew services start mysql

# MongoDB
brew services start mongodb-community
```

## Troubleshooting

### Homebrew Permission Issues
If you encounter permission issues:
```bash
sudo chown -R $(whoami) /opt/homebrew
```

### Node.js Not Found
Make sure nvm is loaded in your shell:
```bash
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
```

### Python Not Found
Make sure pyenv is initialized:
```bash
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
```

### Docker Issues
- Make sure Docker Desktop is running
- For Apple Silicon, Docker images need to be ARM64 compatible
- Use `docker buildx build --platform linux/arm64` for multi-platform builds

## Recommended VS Code Extensions

After installing VS Code, consider these extensions:
- **Remote Development** - SSH, Containers, WSL
- **GitLens** - Git supercharged
- **Prettier** - Code formatter
- **ESLint** - JavaScript linter
- **Python** - Python language support
- **Docker** - Docker extension
- **Thunder Client** - API testing

## Recommended iTerm2 Settings

1. **Profiles** → **Colors** → Use "Solarized Dark" or "Dracula"
2. **Profiles** → **Text** → Use "JetBrains Mono Nerd Font" (size 14-16)
3. **Profiles** → **Keys** → Enable "Natural Text Editing"
4. Install **Oh My Zsh** or use **Starship** (included in setup)

## Additional Resources

- [Homebrew Documentation](https://docs.brew.sh)
- [nvm Documentation](https://github.com/nvm-sh/nvm)
- [pyenv Documentation](https://github.com/pyenv/pyenv)
- [Docker Desktop for Mac](https://docs.docker.com/desktop/mac/)
- [Starship Prompt](https://starship.rs)

## Notes

- All installations use native ARM64 builds for optimal performance
- The script is idempotent - you can run it multiple times safely
- It will skip already installed tools
- Interactive prompts allow you to customize what gets installed

## License

This setup script is provided as-is for personal use.

