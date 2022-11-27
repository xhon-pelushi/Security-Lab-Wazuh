# Security Lab - Wazuh SIEM

Security Information and Event Management (SIEM) lab using Wazuh and Graylog for endpoint monitoring, log collection, and incident response.

## Overview

This project demonstrates security monitoring and incident response capabilities:
- Wazuh SIEM deployment and configuration
- Graylog log aggregation and analysis
- Vulnerability scanning with Nmap and OpenVAS
- pfSense firewall rule management
- VPN access control and monitoring
- Incident response playbook

## Lab Architecture

### Security Stack
- **Wazuh Manager**: Central SIEM server
- **Wazuh Agents**: Endpoint monitoring agents
- **Graylog**: Log aggregation and analysis
- **pfSense**: Network firewall and VPN gateway
- **OpenVAS**: Vulnerability scanner

### Monitoring Coverage
- Windows endpoints (Windows Server, Windows 10/11)
- Linux servers (Ubuntu, CentOS)
- Network devices (routers, switches)
- Application logs

## Features

### Security Monitoring
- Real-time threat detection
- File integrity monitoring
- Log analysis and correlation
- Alert management

### Vulnerability Management
- Automated vulnerability scanning
- Risk assessment and prioritization
- Remediation tracking

### Incident Response
- Automated incident workflows
- Playbook documentation
- Forensic data collection

## Requirements

- Ubuntu 22.04 LTS (Wazuh Manager)
- CentOS 7+ or Ubuntu (Wazuh Agents)
- pfSense 2.5+
- Docker (for Graylog)
- OpenVAS

## License

MIT License

























































