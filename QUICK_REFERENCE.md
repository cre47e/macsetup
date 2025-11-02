# Quick Reference Guide - Mac Studio M4 Max

Common commands and shortcuts for your development environment.

## Homebrew

```bash
# Update everything
brew update && brew upgrade

# Search for packages
brew search <package>

# Install package
brew install <package>

# Install GUI app
brew install --cask <app>

# List installed packages
brew list

# Remove package
brew uninstall <package>

# Clean up old versions
brew cleanup
```

## Node.js (nvm)

```bash
# List available versions
nvm list-remote

# Install specific version
nvm install 20.10.0

# Use specific version
nvm use 20.10.0

# Set default version
nvm alias default 20.10.0

# List installed versions
nvm list

# Current version
node -v
npm -v
```

## Python (pyenv)

```bash
# List available versions
pyenv install --list

# Install version
pyenv install 3.12.6

# Set global version
pyenv global 3.12.6

# Set local version (per project)
pyenv local 3.12.6

# List installed versions
pyenv versions

# Current version
python --version
```

## Git

```bash
# Clone repository
git clone <url>

# Check status
git status

# Add files
git add .
git add <file>

# Commit
git commit -m "message"

# Push
git push

# Pull
git pull

# Create branch
git checkout -b <branch-name>

# Switch branch
git checkout <branch-name>

# View logs
git log --oneline

# Configure (if not done in setup)
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

## Docker

```bash
# Build image
docker build -t <image-name> .

# Run container
docker run <image-name>

# List containers
docker ps
docker ps -a  # all containers

# List images
docker images

# Stop container
docker stop <container-id>

# Remove container
docker rm <container-id>

# Remove image
docker rmi <image-id>

# View logs
docker logs <container-id>

# Execute command in container
docker exec -it <container-id> /bin/bash
```

## PostgreSQL

```bash
# Start service
brew services start postgresql@17

# Stop service
brew services stop postgresql@17

# Connect to database
psql postgres

# Create database
createdb <database-name>

# Connect to specific database
psql <database-name>

# List databases (in psql)
\l

# List tables (in psql)
\dt
```

## Redis

```bash
# Start service
brew services start redis

# Stop service
brew services stop redis

# Connect to Redis CLI
redis-cli

# Test connection
redis-cli ping  # Should return PONG

# Common Redis commands (in redis-cli)
SET key value
GET key
KEYS *
FLUSHALL
```

## MySQL

```bash
# Start service
brew services start mysql

# Stop service
brew services stop mysql

# Connect to MySQL
mysql -u root -p

# Create database (in mysql)
CREATE DATABASE <database-name>;

# Show databases (in mysql)
SHOW DATABASES;
```

## MongoDB

```bash
# Start service
brew services start mongodb-community

# Stop service
brew services stop mongodb-community

# Connect to MongoDB shell
mongosh

# Show databases (in mongosh)
show dbs

# Use database
use <database-name>

# Show collections
show collections
```

## Terminal Shortcuts (iTerm2)

```
⌘ + T          - New tab
⌘ + W          - Close tab
⌘ + K          - Clear screen
⌘ + D          - Split pane vertically
⌘ + Shift + D  - Split pane horizontally
⌘ + [          - Previous tab
⌘ + ]          - Next tab
⌘ + ←          - Previous pane
⌘ + →          - Next pane
⌘ + Enter      - Fullscreen
```

## Useful Commands

```bash
# Find files
fd <pattern>
find . -name <pattern>

# Search in files
rg <pattern>
grep -r <pattern> .

# View file tree
tree
tree -L 2  # 2 levels deep

# System info
neofetch
htop  # interactive process viewer

# Navigate directories (zoxide)
z <directory-name>  # jumps to most used dir
zi                  # interactive mode
```

## VS Code Shortcuts

```
⌘ + P          - Quick file open
⌘ + Shift + P  - Command palette
⌘ + B          - Toggle sidebar
⌘ + `          - Toggle terminal
⌘ + /          - Toggle comment
⌘ + D          - Select next occurrence
⌘ + Shift + K  - Delete line
⌘ + ]          - Indent
⌘ + [          - Outdent
⌘ + \          - Split editor
```

## Project Setup

```bash
# Create new project directory
mkdir ~/Dev/myproject && cd ~/Dev/myproject

# Initialize git repository
git init
git remote add origin <url>

# Initialize Node.js project
npm init -y

# Initialize Python project
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# Initialize Go project
go mod init github.com/username/project

# Initialize Rust project
cargo new myproject
```

## Environment Variables

```bash
# Edit zshrc
nano ~/.zshrc
# or
code ~/.zshrc

# Reload shell config
source ~/.zshrc

# Add to PATH (in ~/.zshrc)
export PATH="/path/to/bin:$PATH"
```

## Services Management

```bash
# List all Homebrew services
brew services list

# Start service
brew services start <service>

# Stop service
brew services stop <service>

# Restart service
brew services restart <service>
```

## Troubleshooting

```bash
# Check Homebrew health
brew doctor

# Fix Homebrew permissions
sudo chown -R $(whoami) /opt/homebrew

# Clear npm cache
npm cache clean --force

# Clear pip cache
pip cache purge

# Reset zsh history
cat /dev/null > ~/.zsh_history

# Check disk space
df -h

# Check system info
system_profiler SPHardwareDataType
```

