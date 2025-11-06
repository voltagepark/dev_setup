#!/usr/bin/env bash

set -e

echo "🚀 Starting Developer Mac Setup..."

# Check for Homebrew
if ! command -v brew &> /dev/null; then
  echo "🍺 Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "✅ Homebrew already installed."
fi

# Check for Ansible
if ! command -v ansible &> /dev/null; then
  echo "📦 Installing Ansible..."
  brew install ansible
else
  echo "✅ Ansible already installed."
fi

# Install Ansible dependencies (if any)
ansible-galaxy install -r requirements.yml || true

# Run the playbook
echo "⚙️ Running Ansible playbook..."
ansible-playbook developer_setup.yml

echo "🎉 Setup complete! Your Mac is ready for development."
