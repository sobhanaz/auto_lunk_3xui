# 🔒 Security Policy - Auto Lunch 3X-UI

## Security Statement

The security of Auto Lunch 3X-UI is a critical priority. We are committed to maintaining a secure codebase and responding promptly to any security vulnerabilities discovered in our project.

This document outlines our security policies, practices, and procedures for reporting security issues.

---

## 📋 Table of Contents

- [Supported Versions](#supported-versions)
- [Security Best Practices](#security-best-practices)
- [Reporting Security Issues](#reporting-security-issues)
- [Security Response Process](#security-response-process)
- [Vulnerability Disclosure Policy](#vulnerability-disclosure-policy)
- [Security Hardening](#security-hardening)
- [Dependencies & Updates](#dependencies--updates)
- [Code Security](#code-security)
- [Infrastructure Security](#infrastructure-security)
- [Compliance](#compliance)
- [Security Audit](#security-audit)
- [Contact & Support](#contact--support)

---

## 🔄 Supported Versions

### Version Support Timeline

| Version | Released | End of Life | Status |
|---------|----------|-------------|--------|
| 1.0.0 | Dec 2024 | Dec 2026 | ✅ Active |
| 0.9.x | Beta | Deprecated | ❌ Unsupported |

### Support Policy

- **Current Version** - Receives all security updates and patches
- **Previous Version** - May receive critical security fixes
- **Older Versions** - No security support provided

### Recommended Practice

**Always use the latest stable version** to ensure you have all security patches and improvements.

```bash
# Check your current version
grep -i "VERSION" auto_xray.sh | head -5

# Update to latest version
git pull upstream main
```

---

## 🛡️ Security Best Practices

### Pre-Deployment Security

#### 1. System Preparation

```bash
# Update system packages
sudo apt update && sudo apt upgrade -y

# Install security tools
sudo apt install -y \
  fail2ban \
  ufw \
  aide \
  rkhunter \
  chkrootkit

# Enable automatic security updates
sudo apt install -y unattended-upgrades
sudo dpkg-reconfigure -plow unattended-upgrades
```

#### 2. Access Control

```bash
# Create dedicated user (optional)
sudo useradd -r -s /bin/bash xui-admin

# Set proper file permissions
sudo chmod 600 auto_xray.sh
sudo chmod 700 /etc/xui/
sudo chmod 640 /etc/xui/*.conf
```

#### 3. Firewall Configuration

```bash
# Enable UFW firewall
sudo ufw enable
sudo ufw default deny incoming
sudo ufw default allow outgoing

# Allow SSH (critical!)
sudo ufw allow 22/tcp

# Allow ACME validation (Let's Encrypt)
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

# Allow custom X-UI port
sudo ufw allow 53747/tcp  # Adjust to your port

# Verify rules
sudo ufw status
```

#### 4. SSH Hardening

```bash
# Edit SSH configuration
sudo nano /etc/ssh/sshd_config

# Recommended settings:
# PermitRootLogin no
# PasswordAuthentication no
# PubkeyAuthentication yes
# X11Forwarding no
# MaxAuthTries 3
# Port 22
# AllowUsers your_username

# Restart SSH
sudo systemctl restart ssh
```

### Runtime Security

#### 1. Credential Management

```bash
# Never hardcode credentials
# Use strong passwords:
# - Minimum 12 characters
# - Mix of uppercase, lowercase, numbers, symbols
# - Avoid dictionary words or patterns
# - Change default credentials immediately

# Example strong password:
# MyP@ssw0rd2024!XuiSecure#Admin

# Use password managers
# - Bitwarden
# - 1Password
# - KeePass
```

#### 2. SSL/TLS Security

```bash
# Verify certificate installation
sudo openssl x509 -in /etc/letsencrypt/live/your-domain.com/cert.pem -text -noout

# Check certificate validity
echo | openssl s_client -servername your-domain.com -connect your-domain.com:443 2>/dev/null | openssl x509 -noout -dates

# Ensure automatic renewal is enabled
sudo certbot renew --dry-run

# Monitor certificate expiration
sudo systemctl enable certbot.timer
```

#### 3. Monitoring & Logging

```bash
# Enable comprehensive logging
sudo journalctl -u xui -f  # Real-time logs

# Monitor for errors
sudo tail -100 /var/log/xui/xui.log

# Check system resources
top -u root
free -h
df -h

# Review authentication logs
sudo tail /var/log/auth.log | grep sudo
```

#### 4. Fail2Ban Configuration

```bash
# Enable and start fail2ban
sudo systemctl enable fail2ban
sudo systemctl start fail2ban

# Create custom jail for X-UI panel
sudo nano /etc/fail2ban/jail.local

[DEFAULT]
bantime = 3600
findtime = 600
maxretry = 5

[sshd]
enabled = true

[xui-panel]
enabled = true
port = 53747
logpath = /var/log/xui/xui.log
maxretry = 10

# Restart fail2ban
sudo systemctl restart fail2ban

# Check status
sudo fail2ban-client status
```

---

## 🚨 Reporting Security Issues

### ⚠️ CRITICAL: Do Not Create Public Issues

**If you discover a security vulnerability:**

1. ❌ **DO NOT** create a public GitHub issue
2. ❌ **DO NOT** post details on social media
3. ❌ **DO NOT** share vulnerability details in forums
4. ✅ **DO** report privately to maintainers
5. ✅ **DO** provide detailed information
6. ✅ **DO** allow reasonable time for fixes

### Responsible Disclosure

We follow the principle of **Responsible Disclosure**:
- Reporter identifies vulnerability
- Reporter notifies maintainers privately
- Maintainers develop fix in private
- Fix is released publicly
- Reporter is credited (optional)

### How to Report

#### Option 1: Email (Recommended)

```
To: security@tecso.team
Subject: [SECURITY] Auto Lunch 3X-UI - [Vulnerability Type]

Include in email:
1. Vulnerability description
2. Affected versions
3. Impact assessment
4. Reproduction steps
5. Proof of concept (if applicable)
6. Suggested fix (if available)
7. Your contact information
```

#### Option 2: GitHub Security Advisory

1. Visit: [GitHub Security Advisory](https://github.com/sobhanaz/auto_lunch_3x-ui/security/advisories)
2. Click "Report a vulnerability"
3. Fill in vulnerability details
4. Submit privately to maintainers

#### Option 3: Telegram (Urgent)

For critical vulnerabilities requiring immediate attention:
- Contact: [@sobhanazimzadeh](https://t.me/sobhanazimzadeh)
- Mark as urgent
- Provide basic information
- Follow up with detailed email

### Vulnerability Report Template

```
## Vulnerability Summary
[Brief description of vulnerability]

## Vulnerability Type
- [ ] Injection (SQL, Command, etc.)
- [ ] Authentication Bypass
- [ ] Authorization/Access Control
- [ ] Cross-site Scripting (XSS)
- [ ] Sensitive Data Exposure
- [ ] Security Misconfiguration
- [ ] Cryptographic Failures
- [ ] Other: [specify]

## Affected Component
[Specify which part of the script is affected]

## Affected Versions
- Version: X.Y.Z
- OS: [Ubuntu, Debian, etc.]
- Bash Version: [e.g., 5.0]

## Severity Assessment
- [ ] Critical (CVSS 9.0-10.0)
- [ ] High (CVSS 7.0-8.9)
- [ ] Medium (CVSS 4.0-6.9)
- [ ] Low (CVSS 0.1-3.9)

CVSS v3.1 Score: [if available]

## Impact
[Describe potential impact - data breach, RCE, DoS, etc.]

## Reproduction Steps
1. [Step 1]
2. [Step 2]
3. [Step 3]

## Proof of Concept
[Code or detailed steps to demonstrate vulnerability]

## Suggested Remediation
[Proposed fix or workaround]

## Timeline
- Discovered: [Date]
- Reported: [Date]
- Expected Fix: [Date]

## Reporter Information
Name: [Your name]
Email: [Your email]
Affiliation: [Optional]
PGP Key: [If applicable]
```

---

## 🔄 Security Response Process

### Response Timeline

| Event | Timeframe | Action |
|-------|-----------|--------|
| **Issue Reported** | Immediate | Acknowledgment sent |
| **Initial Assessment** | 24-48 hours | Severity determined |
| **Development** | Varies | Fix being developed |
| **Testing** | 3-7 days | Patch tested thoroughly |
| **Release** | ASAP | Patch released publicly |
| **Notification** | Same day | Security advisory published |

### Severity Classifications

#### 🔴 Critical (CVSS 9.0-10.0)
- Remote code execution
- Authentication bypass
- Complete data exposure
- System compromise

**Response:** 24-48 hours

#### 🟠 High (CVSS 7.0-8.9)
- Significant access control bypass
- Credential exposure
- Partial data exposure
- Denial of service

**Response:** 3-7 days

#### 🟡 Medium (CVSS 4.0-6.9)
- Limited access bypass
- Information disclosure
- Local escalation of privilege

**Response:** 1-4 weeks

#### 🟢 Low (CVSS 0.1-3.9)
- Minimal impact vulnerabilities
- Best practice improvements

**Response:** Next release

### Fix & Release Process

```
1. Initial Report Received
   ↓
2. Vulnerability Verified
   ↓
3. Fix Developed (Private Branch)
   ↓
4. Code Review (Internal)
   ↓
5. Testing & QA
   ↓
6. Security Audit
   ↓
7. Fix Released
   ↓
8. Public Disclosure
   ↓
9. CVE Assignment (if applicable)
   ↓
10. Credits Published
```

---

## 📣 Vulnerability Disclosure Policy

### Public Disclosure

Once a patch is released:

1. **Security Advisory** published on GitHub
2. **CVE** assigned (if applicable)
3. **Press Release** issued (critical issues)
4. **Email Notification** to registered users
5. **Blog Post** detailing fix

### Example Advisory

```markdown
# Security Advisory: SQL Injection in Configuration Parser

## Summary
A SQL injection vulnerability has been identified in the configuration 
parser that could allow authenticated users to execute arbitrary SQL.

## Severity
High (CVSS 7.2)

## Affected Versions
- 1.0.0, 1.0.1, 1.0.2

## Fixed Version
- 1.0.3

## Impact
Authenticated users can execute arbitrary SQL queries against the 
configuration database.

## Workaround
Restrict access to configuration interface before upgrading.

## Update Instructions
```bash
git pull origin main
git checkout v1.0.3
```

## Credits
Security researcher name (optional)

## References
- [CVE-2024-XXXXX](https://cve.mitre.org)
```

---

## 🔐 Security Hardening

### Code Security Measures

```bash
# 1. Input Validation
# Always validate user input before using
validate_domain() {
    local domain="$1"
    if ! [[ "$domain" =~ ^[a-zA-Z0-9.-]+$ ]]; then
        echo "Invalid domain format" >&2
        return 1
    fi
}

# 2. Escape Output
# Properly escape strings used in commands
escaped_string=$(printf '%s\n' "$user_input" | sed "s/[&/\]/\\\\&/g")

# 3. Use Secure Functions
# Prefer safer alternatives
while IFS= read -r line; do  # Instead of: for line in $(cat file)
    process "$line"
done < "$file"

# 4. Check External Commands
if ! command -v certbot &> /dev/null; then
    echo "Error: certbot not found" >&2
    exit 1
fi
```

### System Security Measures

```bash
# 1. Disable Unnecessary Services
sudo systemctl disable bluetooth.service
sudo systemctl disable avahi-daemon.service

# 2. Enable SELinux/AppArmor (if supported)
sudo systemctl status apparmor

# 3. Regular Security Audits
sudo aide --init
sudo aide --check

# 4. Intrusion Detection
sudo rkhunter --check --skip-keypress

# 5. Log Monitoring
sudo tail -f /var/log/syslog
sudo tail -f /var/log/auth.log
```

---

## 📦 Dependencies & Updates

### Dependency Management

```bash
# View installed packages
apt list --installed

# Check for security updates
apt list --upgradable
sudo apt update

# Automatic updates
sudo unattended-upgrade -d
```

### Known Vulnerable Dependencies

**Current Status:** No known vulnerabilities

We regularly scan for:
- Outdated packages
- Security advisories
- CVE warnings
- Dependency vulnerabilities

### Update Strategy

```bash
# Monthly updates
0 2 1 * * sudo apt update && sudo apt upgrade -y

# Critical updates (immediate)
# Subscribe to: Ubuntu security mailing lists

# Test before production
# 1. Test in staging environment
# 2. Verify functionality
# 3. Deploy to production
```

---

## 🔍 Code Security

### Static Analysis

```bash
# ShellCheck for bash code
shellcheck auto_xray.sh

# All code must pass ShellCheck with no warnings
```

### Security Code Review

- All changes reviewed for security issues
- Focus on:
  - Input validation
  - Output encoding
  - Error handling
  - Authentication/authorization
  - Cryptographic practices
  - Dependency risks

### Secure Coding Practices

1. **Input Validation** - Validate all inputs
2. **Output Encoding** - Encode output appropriately
3. **Error Handling** - Don't expose sensitive info
4. **Authentication** - Secure credential handling
5. **Authorization** - Proper access control
6. **Cryptography** - Use secure algorithms
7. **Dependencies** - Keep dependencies updated

---

## 🏗️ Infrastructure Security

### Hosting & Deployment

- Hosted on **GitHub** (secure platform)
- Uses **GitHub Actions** for CI/CD
- Code signing enabled
- Branch protection active
- Required code reviews

### Access Control

- **Admin Access** - Limited to maintainers
- **Repository Access** - Public read, restricted write
- **Release Access** - Maintainers only
- **Key Management** - Secure key storage

### Monitoring

- GitHub security alerts enabled
- Dependabot scans enabled
- Secret scanning enabled
- Activity logging enabled

---

## ✅ Compliance

### Standards & Frameworks

- **GPL v3** - Open source license
- **OWASP Top 10** - Security best practices
- **CIS Benchmarks** - System hardening
- **NIST Cybersecurity Framework** - Security practices

### Compliance Checklist

- [x] Secure coding practices implemented
- [x] Dependencies tracked
- [x] Vulnerability disclosure policy established
- [x] Security testing enabled
- [x] Incident response plan available
- [x] User security guidance provided

---

## 🔎 Security Audit

### Audit Schedule

- **Quarterly** - Automated security scans
- **Semi-annually** - Manual code review
- **Annually** - External security audit (planned)

### Audit Results

- All critical issues: **Fixed immediately**
- High priority issues: **Fixed within 7 days**
- Medium priority: **Fixed within 30 days**
- Low priority: **Fixed in next release**

### Latest Audit

**Date:** December 2024
**Status:** ✅ No critical issues found
**Recommendations:** 
- Implement automated testing
- Add security documentation

---

## 📞 Contact & Support

### Security Contacts

**Primary:** [security@tecso.team](mailto:security@tecso.team)
**Urgent:** [@sobhanazimzadeh](https://t.me/sobhanazimzadeh) (Telegram)
**General:** [contact@tecso.team](mailto:contact@tecso.team)

### Response Commitment

- ✅ All reports acknowledged within 24 hours
- ✅ Professional and confidential handling
- ✅ Regular status updates
- ✅ Recognition in security advisory (if desired)

### Additional Resources

- **Security Advisory**: [GitHub Advisories](https://github.com/sobhanaz/auto_lunch_3x-ui/security/advisories)
- **Issues**: [GitHub Issues](https://github.com/sobhanaz/auto_lunch_3x-ui/issues)
- **Discussions**: [GitHub Discussions](https://github.com/sobhanaz/auto_lunch_3x-ui/discussions)

---

## 📖 Security Resources

- [OWASP Security Testing Guide](https://owasp.org/www-project-web-security-testing-guide/)
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks/)
- [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework)
- [SANS Secure Coding](https://www.sans.org/white-papers/)

---

## 🙏 Thank You

Thank you for helping keep Auto Lunch 3X-UI secure. Your responsible disclosure helps protect our users.

---

<div align="center">

### Security is everyone's responsibility

**For vulnerabilities, contact:** [security@tecso.team](mailto:security@tecso.team)

Built with 🔒 Security First by Sobhan Azimzadeh

</div>
