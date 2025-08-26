#!/bin/bash
set -e

if [ -z "$TEAGENT_ACCOUNT_TOKEN" ]; then
  echo "ERROR: TEAGENT_ACCOUNT_TOKEN is not set!"
  exit 1
fi

# Install agent only if it's not already installed
if ! command -v te-agent > /dev/null; then
  echo "Installing ThousandEyes agent..."
  ./install_thousandeyes.sh -b "$TEAGENT_ACCOUNT_TOKEN"
fi

echo "Starting ThousandEyes agent..."
exec /etc/init.d/te-agent start -f