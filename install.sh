#!/bin/bash

# Spoon Killer CLI Installation Script

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Default installation directory
INSTALL_DIR="$HOME/.local/bin"

# Ensure the installation directory exists
mkdir -p "$INSTALL_DIR"

# Check if cargo is installed
if ! command -v cargo &> /dev/null; then
    echo -e "${RED}Error: Rust and Cargo are required but not installed.${NC}"
    echo "Please install Rust from https://rustup.rs/"
    exit 1
fi

echo -e "${YELLOW}Building Spoon Killer CLI...${NC}"

# Build the release version
cargo build --release

# Copy the binary to the installation directory
cp target/release/spoon-killer "$INSTALL_DIR/spoon"

# Make it executable
chmod +x "$INSTALL_DIR/spoon"

echo -e "${GREEN}✓ Spoon Killer CLI installed successfully!${NC}"
echo -e "${YELLOW}Installation location: $INSTALL_DIR/spoon${NC}"

# Check if the installation directory is in PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo -e "${YELLOW}⚠️  Warning: $INSTALL_DIR is not in your PATH${NC}"
    echo "Add the following line to your shell profile (~/.bashrc, ~/.zshrc, etc.):"
    echo "  export PATH=\"\$PATH:$INSTALL_DIR\""
    echo ""
    echo "Or run the tool directly with: $INSTALL_DIR/spoon"
else
    echo -e "${GREEN}✓ You can now use 'spoon' command from anywhere!${NC}"
fi

echo ""
echo "Usage examples:"
echo "  spoon https://your-service.com"
echo "  spoon https://your-service.com --term 10"
echo ""
echo "Run 'spoon --help' for more options."