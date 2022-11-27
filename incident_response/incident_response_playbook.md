# Incident Response Playbook

## Overview
This playbook outlines the standard procedures for responding to security incidents detected by Wazuh SIEM.

## Incident Classification

### Severity Levels
- **Critical**: Active breach, data exfiltration, ransomware
- **High**: Unauthorized access, privilege escalation, malware
- **Medium**: Suspicious activity, failed login attempts, policy violations
- **Low**: Informational alerts, minor policy violations

## Response Workflow

### Phase 1: Detection and Analysis

1. **Alert Review**
   - Review Wazuh alerts in dashboard
   - Check Graylog for related log entries
   - Verify alert is not a false positive

2. **Initial Assessment**
   - Determine incident severity
   - Identify affected systems
   - Document initial findings

3. **Containment Decision**
   - Immediate containment for Critical/High incidents
   - Investigate before containment for Medium/Low

### Phase 2: Containment

1. **Short-term Containment**
   - Isolate affected systems from network
   - Block malicious IP addresses at firewall
   - Disable compromised user accounts

2. **Long-term Containment**
   - Apply security patches
   - Update firewall rules
   - Implement additional monitoring

### Phase 3: Eradication

1. **Remove Threat**
   - Remove malware/backdoors
   - Patch vulnerabilities
   - Clean infected files

2. **System Hardening**
   - Review security configurations
   - Update security policies
   - Implement additional controls

### Phase 4: Recovery

1. **System Restoration**
   - Restore from clean backups
   - Verify system integrity
   - Re-enable network access gradually

2. **Monitoring**
   - Increase monitoring for affected systems
   - Review logs for residual activity
   - Document recovery steps

### Phase 5: Post-Incident

1. **Documentation**
   - Complete incident report
   - Document lessons learned
   - Update playbook if needed

2. **Prevention**
   - Implement preventive measures
   - Update security policies
   - Conduct security awareness training

## Common Incident Types

### Malware Detection

**Indicators:**
- File integrity alerts
- Unusual process execution
- Suspicious network connections

**Response:**
1. Quarantine affected system
2. Collect malware samples
3. Run antivirus scan
4. Review system logs
5. Restore from backup if needed

### Unauthorized Access

**Indicators:**
- Failed login attempts
- Unusual login times/locations
- Privilege escalation attempts

**Response:**
1. Disable compromised account
2. Review access logs
3. Check for data exfiltration
4. Reset passwords
5. Review user permissions

### Network Intrusion

**Indicators:**
- Port scan detection
- Unauthorized network connections
- Firewall rule violations

**Response:**
1. Block source IP at firewall
2. Review network logs
3. Check for compromised systems
4. Update firewall rules
5. Monitor for similar activity

## Tools and Commands

### Wazuh
```bash
# View agent status
/var/ossec/bin/wazuh-control status

# View alerts
tail -f /var/ossec/logs/alerts/alerts.log

# Query agent data
/var/ossec/bin/wazuh-control query -a
```

### Log Analysis
```bash
# Search Wazuh logs
grep "alert" /var/ossec/logs/alerts/alerts.log

# Graylog search
# Use web interface: http://graylog-server:9000
```

### Network Investigation
```bash
# Check active connections
netstat -antp

# Monitor network traffic
tcpdump -i eth0 -n

# Check firewall logs
tail -f /var/log/pfSense.log
```

## Escalation

### When to Escalate
- Critical severity incidents
- Incidents affecting multiple systems
- Suspected data breach
- Ransomware detection

### Escalation Contacts
- Security Team Lead
- IT Manager
- CISO (for critical incidents)

## Reporting

### Incident Report Template
1. Incident ID
2. Detection Date/Time
3. Severity Level
4. Affected Systems
5. Timeline of Events
6. Root Cause Analysis
7. Response Actions Taken
8. Lessons Learned
9. Recommendations







































































