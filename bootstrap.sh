#!/bin/bash

# Get the current GitHub username dynamically
GH_USER=$(gh api user -q .login)
REPO_NAME="claude-config"
TARGET_DIR="$HOME/.claude"
REPO_DIR="$HOME/.$REPO_NAME"

echo "🚀 Bootstrapping Claude Code for $GH_USER..."

# 1. Ensure local directories exist
mkdir -p "$TARGET_DIR"

# 2. Clone or Update the config repo
if [ -d "$REPO_DIR/.git" ]; then
    echo "Updating existing config..."
    cd "$REPO_DIR" && git pull
else
    echo "Cloning $REPO_NAME..."
    gh repo clone "$GH_USER/$REPO_NAME" "$REPO_DIR"
fi

# 3. Link the MCP Config
# -f replaces existing files/links
ln -sf "$REPO_DIR/config.json" "$TARGET_DIR/config.json"

# 4. Link the Skills directory
# Claude Code looks for ~/.claude/skills/
rm -rf "$TARGET_DIR/skills" # Remove existing dir to replace with symlink
ln -sf "$REPO_DIR/skills" "$TARGET_DIR/skills"

echo "✅ Done! MCP and Skills are now synced to $REPO_DIR"
