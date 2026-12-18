#!/bin/bash

# update package list and install tree
sudo apt-get update
sudo apt-get install -y tree

#install terraform
# https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli
sudo apt-get update && sudo apt-get install -y gnupg software-properties-common
wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null
gpg --no-default-keyring --keyring /usr/share/keyrings/hashicorp-archive-keyring.gpg --fingerprint
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update
sudo apt-get install terraform


# install aws cli version 2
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