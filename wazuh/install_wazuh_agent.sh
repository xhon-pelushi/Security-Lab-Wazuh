#!/bin/bash
# Wazuh Agent Installation Script
# Installs Wazuh agent and registers with manager

set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <Wazuh_Manager_IP>"
    exit 1
fi

WAZUH_MANAGER_IP=$1

echo "Installing Wazuh Agent..."
echo "Manager IP: $WAZUH_MANAGER_IP"

# Detect OS
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
    VERSION=$VERSION_ID
else
    echo "Cannot detect OS"
    exit 1
fi

# Install dependencies
if [ "$OS" = "ubuntu" ] || [ "$OS" = "debian" ]; then
    apt-get update
    apt-get install -y curl apt-transport-https lsb-release gnupg2
    curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --no-default-keyring --keyring gnupg-ring:/usr/share/keyrings/wazuh.gpg --import
    chmod 644 /usr/share/keyrings/wazuh.gpg
    echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" | tee /etc/apt/sources.list.d/wazuh.list
    apt-get update
    apt-get install wazuh-agent -y
elif [ "$OS" = "centos" ] || [ "$OS" = "rhel" ]; then
    rpm --import https://packages.wazuh.com/key/GPG-KEY-WAZUH
    cat > /etc/yum.repos.d/wazuh.repo << EOF
[wazuh]
gpgcheck=1
gpgkey=https://packages.wazuh.com/key/GPG-KEY-WAZUH
enabled=1
name=Wazuh repository
baseurl=https://packages.wazuh.com/4.x/yum/
protect=1
EOF
    yum install wazuh-agent -y
fi

# Configure agent
sed -i "s/<address>.*<\/address>/<address>$WAZUH_MANAGER_IP<\/address>/g" /var/ossec/etc/ossec.conf

# Register agent with manager
/var/ossec/bin/agent-auth -m $WAZUH_MANAGER_IP

# Start and enable agent
if [ "$OS" = "ubuntu" ] || [ "$OS" = "debian" ]; then
    systemctl daemon-reload
    systemctl enable wazuh-agent
    systemctl start wazuh-agent
elif [ "$OS" = "centos" ] || [ "$OS" = "rhel" ]; then
    systemctl daemon-reload
    systemctl enable wazuh-agent
    systemctl start wazuh-agent
fi

# Check status
systemctl status wazuh-agent --no-pager

echo "Wazuh Agent installed and registered successfully!"
echo "Agent ID: $(grep 'id' /var/ossec/etc/client.keys | cut -d' ' -f1)"







































































