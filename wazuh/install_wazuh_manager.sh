#!/bin/bash
# Wazuh Manager Installation Script
# Installs Wazuh manager on Ubuntu 22.04

set -e

echo "Installing Wazuh Manager..."

# Update system
apt-get update
apt-get upgrade -y

# Install dependencies
apt-get install -y curl apt-transport-https lsb-release gnupg2

# Add Wazuh repository
curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --no-default-keyring --keyring gnupg-ring:/usr/share/keyrings/wazuh.gpg --import
chmod 644 /usr/share/keyrings/wazuh.gpg
echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" | tee /etc/apt/sources.list.d/wazuh.list

# Update package list
apt-get update

# Install Wazuh manager
WAZUH_MANAGER="4.7.0-1" apt-get install wazuh-manager=$WAZUH_MANAGER -y

# Start and enable Wazuh manager
systemctl daemon-reload
systemctl enable wazuh-manager
systemctl start wazuh-manager

# Check status
systemctl status wazuh-manager --no-pager

# Install Wazuh API
apt-get install wazuh-api -y

# Configure API
cat > /var/ossec/api/configuration/security/user.yaml << EOF
auth_token_exp_timeout: 900
rbac_mode: white
rules:
  - name: admin
    rule: { "ROLE": "admin" }
    permissions:
      - resource: "*:*:*"
        actions: ["*"]
EOF

# Start Wazuh API
systemctl enable wazuh-api
systemctl start wazuh-api

echo "Wazuh Manager installed successfully!"
echo "Manager IP: $(hostname -I | awk '{print $1}')"
echo "API Port: 55000"

































































