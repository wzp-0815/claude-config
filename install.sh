#!/bin/bash

# Installation script for Claude Configuration Manager

set -e

echo "Installing Claude Configuration Manager..."

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Make the setup guide script executable
chmod +x "$SCRIPT_DIR/setup_guide.sh"

echo "Setup completed!"
echo ""
echo "To set up Claude configurations in a new environment:"
echo "  $SCRIPT_DIR/setup_guide.sh"
echo ""
echo "The script will provide instructions for setting up Claude configurations"
echo "without transferring sensitive configuration files between environments."