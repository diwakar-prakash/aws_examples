#!/bin/bash
sudo apt-get install tree
cd /tmp
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip -o awscliv2.zip
sudo ./aws/install
rm -rf aws awscliv2.zip

cd "$CODESPACE_VSCODE_FOLDER"

# Auto-load .env in every new terminal session
LOADER='[ -f "$CODESPACE_VSCODE_FOLDER/.env" ] && set -a && source "$CODESPACE_VSCODE_FOLDER/.env" && set +a'
grep -qxF -- "$LOADER" ~/.bashrc || echo "$LOADER" >> ~/.bashrc

# random shit
# echo '[ -f "/workspaces/aws_examples/.env" ] && set -a && source "/workspaces/aws_examples/.env" && set +a' >> ~/.bashrc && source ~/.bashrc