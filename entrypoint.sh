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
# Start agent in foreground if possible
if command -v te-agent > /dev/null; then
  exec te-agent
else
  # Fallback: start service and tail log to keep container alive
  /etc/init.d/te-agent start
  tail -F /var/log/te-agent.log
fi