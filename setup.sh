#!/bin/bash

# Mac Studio M4 Max Development Environment Setup
# Optimized for Apple Silicon (ARM64)

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print colored messages
info() { echo -e "${BLUE}ℹ ${NC}$1"; }
success() { echo -e "${GREEN}✓${NC} $1"; }
warning() { echo -e "${YELLOW}⚠${NC} $1"; }
error() { echo -e "${RED}✗${NC} $1"; }

# Check if running on Apple Silicon
ARCH=$(uname -m)
if [ "$ARCH" != "arm64" ]; then
    warning "This script is optimized for Apple Silicon (ARM64). Detected: $ARCH"
fi

info "Setting up development environment for Mac Studio M4 Max..."
echo ""

# Step 1: Xcode Command Line Tools
info "Step 1/14: Installing Xcode Command Line Tools..."
if xcode-select -p &> /dev/null; then
    success "Xcode Command Line Tools already installed"
else
    info "This will open a dialog. Click 'Install' when prompted."
    xcode-select --install
    read -p "Press Enter after installation completes..."
fi
echo ""

# Step 2: Homebrew
info "Step 2/14: Installing Homebrew..."
if command -v brew &> /dev/null; then
    success "Homebrew already installed"
    brew update
else
    info "Installing Homebrew (this may take a few minutes)..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for Apple Silicon
    if [ -f "/opt/homebrew/bin/brew" ]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
        success "Homebrew installed and added to PATH"
    else
        echo 'eval "$(/usr/local/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/usr/local/bin/brew shellenv)"
    fi
    
    brew doctor
fi
echo ""

# Step 3: Core CLI Tools
info "Step 3/14: Installing core command-line tools..."
CORE_TOOLS="git wget curl gnupg jq tree ripgrep fd bat exa zoxide unzip bash-completion make direnv htop"
for tool in $CORE_TOOLS; do
    if brew list "$tool" &> /dev/null; then
        info "$tool already installed"
    else
        brew install "$tool" 2>/dev/null || brew install --cask "$tool" 2>/dev/null || warning "Could not install $tool"
    fi
done
success "Core tools installed"
echo ""

# Step 4: Git Configuration
info "Step 4/14: Configuring Git..."
read -p "Enter your Git name: " GIT_NAME
read -p "Enter your Git email: " GIT_EMAIL

git config --global user.name "$GIT_NAME"
git config --global user.email "$GIT_EMAIL"
git config --global pull.rebase false
git config --global init.defaultBranch main
git config --global core.editor "code --wait"
git config --global core.autocrlf input
git config --global color.ui auto
success "Git configured"
echo ""

# Step 5: SSH Keys
info "Step 5/14: Setting up SSH keys..."
if [ -f ~/.ssh/id_ed25519 ]; then
    success "SSH key already exists"
else
    read -p "Enter email for SSH key (or press Enter to skip): " SSH_EMAIL
    if [ -n "$SSH_EMAIL" ]; then
        ssh-keygen -t ed25519 -C "$SSH_EMAIL" -f ~/.ssh/id_ed25519 -N ""
        eval "$(ssh-agent -s)"
        ssh-add ~/.ssh/id_ed25519
        info "Your public SSH key (copy this to GitHub/GitLab):"
        cat ~/.ssh/id_ed25519.pub
        pbcopy < ~/.ssh/id_ed25519.pub
        success "SSH key copied to clipboard"
    fi
fi
echo ""

# Step 6: Development Editors & Terminal
info "Step 6/14: Installing editors and terminal..."
EDITOR_TOOLS="visual-studio-code iterm2"
FONTS="font-jetbrains-mono-nerd-font font-fira-code-nerd-font"
for tool in $EDITOR_TOOLS $FONTS; do
    if brew list --cask "$tool" &> /dev/null; then
        info "$tool already installed"
    else
        brew install --cask "$tool" || warning "Could not install $tool"
    fi
done
success "Editors and fonts installed"
echo ""

# Step 7: Node.js via nvm
info "Step 7/14: Installing Node.js via nvm..."
if [ -d "$HOME/.nvm" ] || command -v nvm &> /dev/null; then
    success "nvm already installed"
else
    brew install nvm
    mkdir -p ~/.nvm
    
    # Add nvm to zshrc
    cat >> ~/.zshrc << 'EOF'

# NVM Configuration
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
EOF
    
    export NVM_DIR="$HOME/.nvm"
    [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
    
    info "Installing latest LTS Node.js..."
    nvm install --lts
    nvm use --default --lts
    nvm alias default lts/*
    
    success "Node.js $(node -v) and npm $(npm -v) installed"
fi
echo ""

# Step 8: Python via pyenv
info "Step 8/14: Installing Python via pyenv..."
if command -v pyenv &> /dev/null; then
    success "pyenv already installed"
else
    brew install pyenv pipx
    
    # Add pyenv to zshrc
    cat >> ~/.zshrc << 'EOF'

# Pyenv Configuration
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
EOF
    
    export PYENV_ROOT="$HOME/.pyenv"
    export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init -)"
    
    info "Installing Python 3.12.6..."
    pyenv install 3.12.6
    pyenv global 3.12.6
    
    pipx ensurepath
    
    success "Python $(python --version) installed"
fi
echo ""

# Step 9: Additional Languages (Optional)
info "Step 9/14: Installing additional languages..."
read -p "Install Go? (y/n): " INSTALL_GO
read -p "Install Rust? (y/n): " INSTALL_RUST
read -p "Install Java (via sdkman)? (y/n): " INSTALL_JAVA

if [ "$INSTALL_GO" = "y" ]; then
    if command -v go &> /dev/null; then
        success "Go already installed"
    else
        brew install go
        success "Go $(go version | awk '{print $3}') installed"
    fi
fi

if [ "$INSTALL_RUST" = "y" ]; then
    if command -v rustc &> /dev/null; then
        success "Rust already installed"
    else
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
        source "$HOME/.cargo/env"
        success "Rust $(rustc --version) installed"
    fi
fi

if [ "$INSTALL_JAVA" = "y" ]; then
    if [ -d "$HOME/.sdkman" ]; then
        success "SDKMAN already installed"
    else
        curl -s "https://get.sdkman.io" | bash
        source "$HOME/.sdkman/bin/sdkman-init.sh"
        sdk install java 21.0.1-tem
        success "Java installed via SDKMAN"
    fi
fi
echo ""

# Step 10: Databases
info "Step 10/14: Installing databases..."
read -p "Install PostgreSQL? (y/n): " INSTALL_PG
read -p "Install Redis? (y/n): " INSTALL_REDIS
read -p "Install MySQL? (y/n): " INSTALL_MYSQL
read -p "Install MongoDB? (y/n): " INSTALL_MONGO

if [ "$INSTALL_PG" = "y" ]; then
    if brew list postgresql@16 &> /dev/null || brew list postgresql@17 &> /dev/null; then
        success "PostgreSQL already installed"
    else
        brew install postgresql@17
        brew services start postgresql@17
        success "PostgreSQL installed and started"
    fi
fi

if [ "$INSTALL_REDIS" = "y" ]; then
    if brew list redis &> /dev/null; then
        success "Redis already installed"
    else
        brew install redis
        brew services start redis
        success "Redis installed and started"
    fi
fi

if [ "$INSTALL_MYSQL" = "y" ]; then
    if brew list mysql &> /dev/null; then
        success "MySQL already installed"
    else
        brew install mysql
        brew services start mysql
        success "MySQL installed and started"
    fi
fi

if [ "$INSTALL_MONGO" = "y" ]; then
    if brew list mongodb-community &> /dev/null; then
        success "MongoDB already installed"
    else
        brew tap mongodb/brew
        brew install mongodb-community
        brew services start mongodb-community
        success "MongoDB installed and started"
    fi
fi
echo ""

# Step 11: Docker
info "Step 11/14: Installing Docker..."
read -p "Install Docker Desktop? (y/n): " INSTALL_DOCKER

if [ "$INSTALL_DOCKER" = "y" ]; then
    if command -v docker &> /dev/null; then
        success "Docker already installed"
    else
        brew install --cask docker
        info "Docker Desktop installed. Please open it from Applications to complete setup."
    fi
fi
echo ""

# Step 12: Terminal Enhancement (Starship)
info "Step 12/14: Installing Starship prompt..."
read -p "Install Starship prompt? (y/n): " INSTALL_STARSHIP

if [ "$INSTALL_STARSHIP" = "y" ]; then
    if command -v starship &> /dev/null; then
        success "Starship already installed"
    else
        brew install starship
        cat >> ~/.zshrc << 'EOF'

# Starship Prompt
eval "$(starship init zsh)"
EOF
        success "Starship installed"
    fi
fi
echo ""

# Step 13: Additional Tools
info "Step 13/14: Installing additional useful tools..."
ADDITIONAL_TOOLS="gh act watchman neofetch"
for tool in $ADDITIONAL_TOOLS; do
    if brew list "$tool" &> /dev/null || brew list --cask "$tool" &> /dev/null; then
        info "$tool already installed"
    else
        read -p "Install $tool? (y/n): " INSTALL
        if [ "$INSTALL" = "y" ]; then
            brew install "$tool" || brew install --cask "$tool" || warning "Could not install $tool"
        fi
    fi
done
echo ""

# Step 14: Create Dev Directory
info "Step 14/14: Creating development directory..."
mkdir -p ~/Dev
success "Created ~/Dev directory"
echo ""

# Final Summary
echo ""
success "=========================================="
success "Setup Complete!"
success "=========================================="
echo ""
info "Next steps:"
info "1. Restart your terminal or run: source ~/.zshrc"
info "2. Open Docker Desktop if you installed it"
info "3. Verify installations:"
echo ""
echo "  git --version"
echo "  brew --version"
echo "  node -v && npm -v"
echo "  python --version"
echo "  docker --version"
echo ""
info "4. Start coding in ~/Dev"
echo ""
success "Your Mac Studio M4 Max is ready for development! 🚀"

