# Helper Scripts

A collection of utility scripts.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/refo/helper-scripts/main/install.sh | bash -s -- <script-name>
```

## Available Scripts

### claude-hub

Launch Claude Code with a custom API endpoint.

```bash
# Install
curl -fsSL https://raw.githubusercontent.com/refo/helper-scripts/main/install.sh | bash -s -- claude-hub

# First run — interactive setup prompts for endpoint URL and API key
claude-hub

# Re-run setup to change endpoint or rotate key
claude-hub --setup

# Use like normal claude, all args forwarded
claude-hub --model sonnet
```

Config stored at `~/.config/claude-hub/env`.
