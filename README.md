# Claude GitHub Actions

Custom GitHub Actions setup for running Claude Code on self-hosted runners without billing restrictions.

## Features

- ✅ Runs on self-hosted runners
- ✅ No GitHub billing requirements
- ✅ Direct Anthropic API authentication
- ✅ Custom GitHub App for repository access
- ✅ Reusable workflows for multiple repositories

## Quick Start

### 1. Create Your GitHub App

Use the provided manifest to create your GitHub App:

```bash
# Copy the manifest
cat github-app-manifest.json

# Go to: https://github.com/organizations/YOUR_ORG/settings/apps/new
# Or: https://github.com/settings/apps/new
# Paste the manifest and create the app
```

### 2. Configure Secrets

After creating your GitHub App:

1. Download the private key (.pem file)
2. Note the App ID
3. Run the setup script:

```bash
./scripts/setup-secrets.sh YOUR_REPO_OWNER/YOUR_REPO
```

### 3. Add Workflow to Your Repository

Copy one of the workflow templates to your repository:

```yaml
# .github/workflows/claude.yml
name: Claude Code

uses: YOUR_USERNAME/claude-github-actions/.github/workflows/claude-reusable.yml@main
secrets:
  ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
  CLAUDE_APP_ID: ${{ secrets.CLAUDE_APP_ID }}
  CLAUDE_APP_PRIVATE_KEY: ${{ secrets.CLAUDE_APP_PRIVATE_KEY }}
```

## Workflows

- **claude-reusable.yml** - Reusable workflow for @claude mentions
- **claude-review.yml** - Manual PR review workflow
- **claude-issue.yml** - Issue automation workflow

## Requirements

- GitHub App with appropriate permissions
- Anthropic API key
- Self-hosted runner (or GitHub-hosted runners)

## License

MIT