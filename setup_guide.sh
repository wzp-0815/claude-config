#!/bin/bash

# Claude Configuration Setup Script
# This script provides instructions for setting up Claude configurations in a new environment
# without copying potentially sensitive configuration files

set -e

echo "Claude Configuration Setup"
echo "=========================="
echo ""
echo "This script provides guidance on setting up Claude configurations in a new environment."
echo "It does NOT copy configuration files that may contain sensitive information."
echo ""

show_skills_setup() {
    echo "1. Skills Setup:"
    echo "   Skills are typically stored in ~/.claude/skills/"
    echo "   To install skills in a new environment:"
    echo "   - Check if skills are part of plugins (they will be installed automatically)"
    echo "   - For standalone skills, clone or copy the skill directories to ~/.claude/skills/"
    echo "   - Many skills can be reinstalled through their parent plugins"
    echo ""
}

show_plugins_setup() {
    echo "2. Plugins Setup:"
    echo "   Plugins are managed automatically by Claude Code."
    echo "   To reinstall plugins in a new environment:"
    echo "   - Use the command: ccw install <plugin-name>"
    echo "   - Or reinstall plugins from the enabledPlugins section in settings"
    echo "   - Common plugins include: claude-mem, document-skills, claude-hud, everything-claude-code"
    echo ""
}

show_mcp_setup() {
    echo "3. MCP (Model Context Protocol) Setup:"
    echo "   MCP configurations are typically stored in plugin directories."
    echo "   To set up MCP servers in a new environment:"
    echo "   - MCP configurations come with their respective plugins"
    echo "   - The everything-claude-code plugin contains mcp-configs"
    echo "   - Check ~/.claude/plugins/marketplaces/everything-claude-code/mcp-configs/ after plugin installation"
    echo ""
}

show_settings_guidance() {
    echo "4. Settings Guidance:"
    echo "   The settings.json file contains sensitive information like API keys."
    echo "   DO NOT transfer this file directly between environments."
    echo "   Instead, in the new environment:"
    echo "   - Create a new settings.json file with your credentials"
    echo "   - Configure the enabledPlugins section based on your needs"
    echo "   - Set up your preferred statusLine configuration"
    echo ""
}

show_manual_steps() {
    echo "5. Manual Configuration Steps:"
    echo "   After installing the core components, you may need to:"
    echo "   - Configure your ANTHROPIC_AUTH_TOKEN and other credentials"
    echo "   - Set up any custom statusLine commands"
    echo "   - Re-enable your preferred plugins"
    echo "   - Customize your CLAUDE.md with project-specific instructions"
    echo ""
}

show_plugin_install_commands() {
    echo "6. Common Plugin Installation Commands:"
    echo "   ccw install claude-mem@thedotmack"
    echo "   ccw install document-skills@anthropic-agent-skills"
    echo "   ccw install example-skills@anthropic-agent-skills"
    echo "   ccw install claude-hud@claude-hud"
    echo "   ccw install everything-claude-code@everything-claude-code"
    echo "   ccw install github@claude-plugins-official"
    echo ""
}

show_backup_warning() {
    echo "7. Important Security Notes:"
    echo "   - Never share settings.json or other configuration files containing API keys"
    echo "   - Store sensitive credentials in environment variables when possible"
    echo "   - Review all configuration files for sensitive data before sharing"
    echo ""
}

# Execute functions to show information
show_skills_setup
show_plugins_setup
show_mcp_setup
show_settings_guidance
show_manual_steps
show_plugin_install_commands
show_backup_warning

echo "Setup Complete!"
echo ""
echo "Remember: This guide helps you set up Claude configurations without transferring"
echo "potentially sensitive configuration files between environments."