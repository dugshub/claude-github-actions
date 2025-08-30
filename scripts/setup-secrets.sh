#!/bin/bash

# Setup script for Claude GitHub Actions secrets

if [ $# -eq 0 ]; then
    echo "Usage: ./setup-secrets.sh REPO_OWNER/REPO_NAME"
    echo "Example: ./setup-secrets.sh pattern-stack/backend-patterns"
    exit 1
fi

REPO=$1

echo "Setting up secrets for repository: $REPO"
echo "================================="
echo ""

# Check if required environment variables are set
if [ -z "$CLAUDE_APP_ID" ]; then
    read -p "Enter your GitHub App ID: " CLAUDE_APP_ID
fi

if [ -z "$CLAUDE_APP_PRIVATE_KEY_PATH" ]; then
    read -p "Enter path to your GitHub App private key (.pem): " CLAUDE_APP_PRIVATE_KEY_PATH
fi

if [ -z "$ANTHROPIC_API_KEY" ]; then
    read -sp "Enter your Anthropic API key: " ANTHROPIC_API_KEY
    echo ""
fi

echo ""
echo "Adding secrets to repository..."

# Add the App ID secret
gh secret set CLAUDE_APP_ID --body "$CLAUDE_APP_ID" --repo "$REPO"

# Add the private key secret
if [ -f "$CLAUDE_APP_PRIVATE_KEY_PATH" ]; then
    gh secret set CLAUDE_APP_PRIVATE_KEY < "$CLAUDE_APP_PRIVATE_KEY_PATH" --repo "$REPO"
else
    echo "Error: Private key file not found at $CLAUDE_APP_PRIVATE_KEY_PATH"
    exit 1
fi

# Add Anthropic API key
gh secret set ANTHROPIC_API_KEY --body "$ANTHROPIC_API_KEY" --repo "$REPO"

echo ""
echo "✅ Secrets added successfully!"
echo ""
echo "Next steps:"
echo "1. Add the workflow to your repository"
echo "2. Install the GitHub App on your repository"
echo "3. Test by creating an issue with '@claude' in it"