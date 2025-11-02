#!/bin/bash

# Verification script for Mac Studio M4 Max development environment

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

success() { echo -e "${GREEN}✓${NC} $1"; }
error() { echo -e "${RED}✗${NC} $1"; }
info() { echo -e "${BLUE}ℹ${NC} $1"; }
warning() { echo -e "${YELLOW}⚠${NC} $1"; }

echo ""
info "Verifying Mac Studio M4 Max Development Environment"
echo "=================================================="
echo ""

# Check system architecture
ARCH=$(uname -m)
if [ "$ARCH" = "arm64" ]; then
    success "Running on Apple Silicon (ARM64)"
else
    warning "Architecture: $ARCH (expected arm64)"
fi
echo ""

# Core tools
info "Checking core tools..."

check_command() {
    if command -v "$1" &> /dev/null; then
        VERSION=$($1 --version 2>&1 | head -n 1)
        success "$1: $VERSION"
        return 0
    else
        error "$1: Not installed"
        return 1
    fi
}

check_command "git"
check_command "brew"
check_command "curl"
check_command "wget"
echo ""

# Development languages
info "Checking development languages..."

# Node.js
if command -v node &> /dev/null; then
    success "Node.js: $(node -v)"
    success "npm: $(npm -v)"
else
    error "Node.js: Not installed"
fi

# Python
if command -v python3 &> /dev/null; then
    success "Python: $(python3 --version)"
else
    error "Python: Not installed"
fi

# Go
if command -v go &> /dev/null; then
    success "Go: $(go version | awk '{print $3}')"
else
    warning "Go: Not installed (optional)"
fi

# Rust
if command -v rustc &> /dev/null; then
    success "Rust: $(rustc --version)"
else
    warning "Rust: Not installed (optional)"
fi

# Java
if command -v java &> /dev/null; then
    success "Java: $(java -version 2>&1 | head -n 1)"
else
    warning "Java: Not installed (optional)"
fi
echo ""

# Version managers
info "Checking version managers..."

if [ -d "$HOME/.nvm" ] || command -v nvm &> /dev/null; then
    success "nvm: Installed"
else
    error "nvm: Not installed"
fi

if command -v pyenv &> /dev/null; then
    success "pyenv: $(pyenv --version)"
else
    error "pyenv: Not installed"
fi
echo ""

# Databases
info "Checking databases..."

if command -v psql &> /dev/null; then
    success "PostgreSQL: $(psql --version)"
else
    warning "PostgreSQL: Not installed (optional)"
fi

if command -v redis-cli &> /dev/null; then
    success "Redis: Installed"
else
    warning "Redis: Not installed (optional)"
fi

if command -v mysql &> /dev/null; then
    success "MySQL: Installed"
else
    warning "MySQL: Not installed (optional)"
fi

if command -v mongod &> /dev/null; then
    success "MongoDB: Installed"
else
    warning "MongoDB: Not installed (optional)"
fi
echo ""

# Containerization
info "Checking containerization..."

if command -v docker &> /dev/null; then
    success "Docker: $(docker --version)"
    if docker info &> /dev/null; then
        success "Docker: Running"
    else
        warning "Docker: Installed but not running"
    fi
else
    warning "Docker: Not installed (optional)"
fi
echo ""

# Editors
info "Checking editors..."

if [ -d "/Applications/Visual Studio Code.app" ] || command -v code &> /dev/null; then
    success "VS Code: Installed"
else
    warning "VS Code: Not installed (optional)"
fi

if [ -d "/Applications/iTerm.app" ]; then
    success "iTerm2: Installed"
else
    warning "iTerm2: Not installed (optional)"
fi
echo ""

# Terminal tools
info "Checking terminal enhancements..."

if command -v starship &> /dev/null; then
    success "Starship: Installed"
else
    warning "Starship: Not installed (optional)"
fi

if command -v zoxide &> /dev/null; then
    success "zoxide: Installed"
else
    warning "zoxide: Not installed (optional)"
fi
echo ""

# SSH Keys
info "Checking SSH keys..."

if [ -f ~/.ssh/id_ed25519 ] || [ -f ~/.ssh/id_rsa ]; then
    success "SSH key: Found"
else
    warning "SSH key: Not found (run ssh-keygen to create one)"
fi
echo ""

# Homebrew status
info "Checking Homebrew..."

if command -v brew &> /dev/null; then
    brew doctor &> /dev/null
    if [ $? -eq 0 ]; then
        success "Homebrew: Healthy"
    else
        warning "Homebrew: Has issues (run 'brew doctor' for details)"
    fi
fi
echo ""

# Summary
echo ""
info "=================================================="
info "Verification Complete"
info "=================================================="
echo ""

