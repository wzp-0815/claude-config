# Claude Configuration Manager

Document and guide the setup of Claude configurations including skills, plugins and MCP configurations. Ensure they can be safely migrated to a new environment without exposing sensitive information.

## Project Goals

- Document Claude Code configurations, skills, and MCP plugins
- Enable secure migration of configurations to new environments
- Maintain security by avoiding transfer of sensitive information
- Provide automated setup guidance

## Principles

- **DO NOT** transfer any private information like access tokens, access keys, and passwords
- Document setup procedures rather than copying sensitive configuration files
- Keep configurations portable and environment-agnostic
- Maintain clear separation between configuration and secrets

## Components

This project includes:
- Documentation for Claude Code skills setup
- Plugin installation procedures
- MCP (Model Context Protocol) server setup instructions
- Setup scripts and guidance

## Security

All setup procedures are designed to avoid sharing sensitive information. Configuration files containing credentials should never be copied directly between environments.

## Usage

### Setting Up a New Environment

To set up Claude configurations in a new environment:

```bash
./setup_guide.sh
```

This will provide step-by-step instructions for:

1. Installing skills
2. Installing and configuring plugins
3. Setting up MCP servers
4. Configuring settings without sensitive data
5. Performing manual configuration steps

### Configuration Elements

The setup guide covers:

- Skills (stored in ~/.claude/skills/)
- Plugins (managed via ccw install commands)
- MCP configurations (typically part of plugins)
- Rules, workflows, agents (usually part of plugins/skills)
- Secure settings configuration

## Important Notes

- The setup guide provides instructions without transferring sensitive configuration files
- API keys and other sensitive credentials must be configured separately in each environment
- Plugin installation commands are provided for common configurations
- Always review configuration files for sensitive information before sharing
