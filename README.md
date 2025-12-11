# 🚀 Auto Lunch 3X-UI - Advanced X-Ray Panel Automation

![Auto Lunch 3X-UI](auto_xray.png)

> **Automated X-Ray Panel Deployment & SSL Certificate Management** - Professional-grade bash automation script for seamless 3X-UI panel installation, SSL/TLS certificate provisioning, and server optimization.

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
[![GitHub Release](https://img.shields.io/github/v/release/sobhanaz/auto_lunch_3x-ui?include_prereleases)](https://github.com/sobhanaz/auto_lunch_3x-ui/releases)
[![Shell Script](https://img.shields.io/badge/Shell_Script-121011?logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Status](https://img.shields.io/badge/status-active-success.svg)]()
[![Contributions](https://img.shields.io/badge/contributions-welcome-brightgreen.svg)](CONTRIBUTING.md)

---

## 📋 Table of Contents

- [Overview](#overview)
- [✨ Features](#features)
- [🔧 System Requirements](#system-requirements)
- [🚀 Quick Start](#quick-start)
- [📖 Installation Guide](#installation-guide)
- [⚙️ Configuration & Parameters](#configuration--parameters)
- [📝 Default Configuration](#default-configuration)
- [🔒 Security Considerations](#security-considerations)
- [🛠️ Advanced Usage](#advanced-usage)
- [🐛 Troubleshooting](#troubleshooting)
- [📚 Documentation](#documentation)
- [🤝 Contributing](#contributing)
- [📜 License](#license)
- [👤 Author](#author)
- [💬 Support & Contact](#support--contact)

---

## Overview

**Auto Lunch 3X-UI** is a powerful, open-source automation framework designed for system administrators and DevOps engineers who need to rapidly deploy and manage X-Ray proxy panels with enterprise-grade SSL/TLS security.

This bash script eliminates manual configuration by providing:
- ✅ Automated ACME certificate provisioning
- ✅ Zero-downtime SSL/TLS installation
- ✅ Complete 3X-UI panel setup and configuration
- ✅ Unlimited server capacity optimization
- ✅ Interactive parameter configuration
- ✅ Production-ready deployment

---

## ✨ Features

### 🔐 Security & SSL/TLS
- **Automated ACME Certificate Management** - Seamless Let's Encrypt integration
- **SSL/TLS Installation** - Zero-touch HTTPS provisioning
- **Renewal Automation** - Built-in certificate auto-renewal
- **Security Hardening** - Best practices enforcement
- **Domain Validation** - Automated domain verification

### 🎯 Installation & Configuration
- **One-Command Setup** - Single bash script deployment
- **Interactive Configuration** - User-friendly parameter input
- **Customizable Defaults** - Pre-configured for quick deployment
- **Dynamic Web Paths** - Flexible X-UI panel routing
- **Port Configuration** - Custom port assignment

### ⚡ Performance & Optimization
- **Server Optimization** - Unlimited capacity utilization
- **Resource Management** - Efficient system utilization
- **Auto-Updates** - Keep 3X-UI panel current
- **Sanity Checks** - Pre-flight validation

### 🖥️ System Integration
- **Cross-Platform Compatibility** - Linux/Unix support
- **Systemd Integration** - Service management
- **Bash Automation** - Shell scripting excellence
- **Error Handling** - Robust failure recovery

---

## 🔧 System Requirements

| Requirement | Minimum | Recommended |
|-------------|---------|-------------|
| **OS** | Ubuntu 18.04 / Debian 10 | Ubuntu 20.04+ / Debian 11+ |
| **Kernel** | Linux 4.15+ | Linux 5.4+ |
| **RAM** | 512 MB | 2 GB+ |
| **Disk Space** | 1 GB free | 5 GB+ |
| **Network** | IPv4 connectivity | IPv4 + IPv6 |
| **Privileges** | Root/sudo access | Root/sudo access |
| **Bash** | Version 4.0+ | Version 5.0+ |
| **Internet** | Outbound HTTPS | Stable connection |

### Prerequisites
- Linux/Unix-based system
- Root or sudo privileges
- Active internet connection
- Valid domain name
- Email account for SSL certificates

---

## 🚀 Quick Start

### 30-Second Installation

```bash
# Clone the repository
git clone https://github.com/sobhanaz/auto_lunch_3x-ui.git

# Navigate to directory
cd auto_lunch_3x-ui

# Grant execution permissions
chmod +x auto_xray.sh

# Run with root privileges
sudo bash auto_xray.sh
```

---

## 📖 Installation Guide

### Step 1: Clone Repository

```bash
git clone https://github.com/sobhanaz/auto_lunch_3x-ui.git
cd auto_lunch_3x-ui
```

**Alternative Methods:**
```bash
# Using HTTPS with Personal Access Token
git clone https://github.com/sobhanaz/auto_lunch_3x-ui.git

# Using SSH (if configured)
git clone git@github.com:sobhanaz/auto_lunch_3x-ui.git

# Download ZIP
wget https://github.com/sobhanaz/auto_lunch_3x-ui/archive/refs/heads/main.zip
unzip main.zip
cd auto_lunch_3x-ui-main
```

### Step 2: Set Permissions

```bash
# Make script executable
chmod +x auto_xray.sh

# Verify permissions
ls -la auto_xray.sh
# Output: -rwxr-xr-x 1 user group size date auto_xray.sh
```

### Step 3: Execute Script

```bash
# Run with root privileges (required for system-level operations)
sudo bash auto_xray.sh

# Or if you're already root
bash auto_xray.sh
```

### Step 4: Interactive Configuration

Follow the interactive prompts:

```
Enter ssl email domain (default: gmail.com): [your-email-domain]
Enter your Domain Name (default: alphashell.com): [your-domain.com]
Enter username (default: 4lph4shell747): [desired-username]
Enter password (default: 4lph4shell@747): [secure-password]
Enter port number (default: 53747): [port-number]
Enter web base path (default: /alphashell): [/your-path]
```

---

## ⚙️ Configuration & Parameters

### Interactive Parameters Explained

#### 📧 SSL Email Domain
```bash
Purpose: Email provider domain for ACME certificate registration
Examples: gmail.com, yahoo.com, outlook.com, your-domain.com
Default: gmail.com
Important: Must be a valid email domain
```

**Why it matters:** Used for ACME (Let's Encrypt) certificate validation and notifications.

#### 🌐 Domain Name
```bash
Purpose: Primary domain for SSL certificate and panel access
Examples: panel.example.com, vpn-admin.yourdomain.com
Default: alphashell.com
Important: Must resolve to your server's IP address
Requirements:
  - Valid DNS A/AAAA records
  - Server accessible on port 80 (HTTP)
  - No wildcard domains for Let's Encrypt
```

**DNS Setup Example:**
```dns
example.com.     A     192.168.1.1
panel            A     192.168.1.1
```

#### 👤 Username
```bash
Purpose: Admin username for 3X-UI panel authentication
Examples: admin, panel_admin, xui_master
Default: 4lph4shell747
Constraints: Alphanumeric, no special characters recommended
```

#### 🔐 Password
```bash
Purpose: Admin password for 3X-UI panel authentication
Requirements:
  - Minimum 8 characters (recommended 12+)
  - Mix of uppercase, lowercase, numbers, symbols
  - Avoid common words or patterns
Examples: MyP@ssw0rd2024!, Secure#Panel$123
Default: 4lph4shell@747
```

#### 🔌 Port Number
```bash
Purpose: Listen port for X-UI panel web interface
Range: 1-65535 (privileged: 1-1023 requires root)
Recommended: 8443, 53747, 9999 (non-privileged)
Default: 53747
Avoid: 22 (SSH), 80 (HTTP), 443 (HTTPS if proxy)
```

#### 🛣️ Web Base Path
```bash
Purpose: URL path for panel access
Examples: /alphashell, /admin, /panel, /xui-api
Default: /alphashell
Format: Must start with /
Full URL: https://your-domain.com:port/web-base-path
```

---

## 📝 Default Configuration

The script includes production-ready defaults that can be customized:

```bash
# Email domain for SSL notifications
DEFAULT_sslDOMAIN="gmail.com"

# Primary domain for SSL certificate
DEFAULT_DOMAIN="alphashell.com"

# Admin panel credentials
DEFAULT_USERNAME="4lph4shell747"
DEFAULT_PASSWORD="4lph4shell@747"

# Network configuration
DEFAULT_PORT="53747"
DEFAULT_WEB_BASE_PATH="/alphashell"

# Customization flag
DEFAULT_CUSTOMIZE="y"
```

### Customizing Defaults

Edit `auto_xray.sh` before execution:

```bash
nano auto_xray.sh

# Find and modify the DEFAULT_ variables
# Save: Ctrl+X, then Y, then Enter
```

---

## 🔒 Security Considerations

### 🛡️ Pre-Deployment Security Checklist

- [ ] Use strong, unique passwords (12+ characters, mixed case, symbols)
- [ ] Ensure domain DNS is properly configured and validated
- [ ] Verify firewall rules allow port 80 and 443 for ACME validation
- [ ] Update system packages before running: `sudo apt update && sudo apt upgrade`
- [ ] Keep SSH keys secure and use key-based authentication
- [ ] Consider using UFW firewall: `sudo ufw enable`
- [ ] Enable fail2ban for brute-force protection
- [ ] Schedule regular backups of panel configuration

### 🔐 Post-Deployment Security

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Enable firewall
sudo ufw enable
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw allow 53747/tcp  # Adjust to your port

# Install fail2ban
sudo apt install fail2ban
sudo systemctl enable fail2ban

# Check SSL certificate
sudo openssl x509 -in /path/to/cert.pem -text -noout

# Certificate renewal
sudo certbot renew --dry-run
```

### ⚠️ Important Security Notes

1. **Change Default Credentials** - Always use custom username/password
2. **Secure Communication** - Always use HTTPS (enforce in your proxy rules)
3. **Regular Backups** - Backup `/etc/xui/` directory weekly
4. **Monitor Logs** - Check `/var/log/xui/` for suspicious activity
5. **Update Regularly** - Keep 3X-UI and system packages current
6. **Certificate Renewal** - Ensure auto-renewal is enabled
7. **Rate Limiting** - Implement DDoS protection
8. **Access Control** - Restrict panel access by IP when possible

---

## 🛠️ Advanced Usage

### Manual Configuration

```bash
# Skip interactive prompts (non-interactive mode)
# Create a configuration file
cat > config.env << EOF
sslDOMAIN="gmail.com"
DOMAIN="your-domain.com"
username="admin"
password="SecurePass123!"
port="53747"
web_base_path="/admin"
EOF

# Source and execute
source config.env
sudo bash auto_xray.sh
```

### Service Management

```bash
# Check service status
sudo systemctl status xui

# Restart service
sudo systemctl restart xui

# View service logs
sudo journalctl -u xui -f

# Enable auto-start
sudo systemctl enable xui
```

### Certificate Management

```bash
# Renew SSL certificate manually
sudo certbot renew --force-renewal

# List certificates
sudo certbot certificates

# View certificate details
openssl x509 -in /etc/letsencrypt/live/your-domain.com/cert.pem -text -noout
```

### Backup & Restore

```bash
# Backup panel configuration
sudo tar -czf xui-backup-$(date +%Y%m%d).tar.gz /etc/xui/

# Restore from backup
sudo tar -xzf xui-backup-20240101.tar.gz -C /

# List backup contents
tar -tzf xui-backup-20240101.tar.gz
```

---

## 🐛 Troubleshooting

### Common Issues & Solutions

#### ❌ "Permission Denied" Error

```bash
Error: Permission denied
Solution:
  # Ensure script has execute permissions
  chmod +x auto_xray.sh
  
  # Run with sudo
  sudo bash auto_xray.sh
```

#### ❌ Domain Name Resolution Failed

```bash
Error: Cannot resolve domain
Solution:
  # Verify DNS records
  nslookup your-domain.com
  dig your-domain.com
  
  # Check DNS propagation
  ping your-domain.com
  
  # Update /etc/resolv.conf if needed
  sudo nano /etc/resolv.conf
  # Add: nameserver 8.8.8.8
```

#### ❌ SSL Certificate Generation Failed

```bash
Error: ACME validation failed
Solution:
  # Verify port 80 is accessible
  sudo netstat -tlnp | grep :80
  
  # Ensure firewall allows port 80
  sudo ufw allow 80/tcp
  
  # Check ACME logs
  sudo tail -f /var/log/letsencrypt/letsencrypt.log
  
  # Force renewal
  sudo certbot renew --force-renewal
```

#### ❌ Panel Not Accessible

```bash
Error: Cannot access panel at https://domain.com:port/path
Solution:
  # Check if service is running
  sudo systemctl status xui
  
  # Verify port is listening
  sudo netstat -tlnp | grep 53747
  
  # Check firewall rules
  sudo ufw status
  
  # Review panel logs
  sudo tail -f /var/log/xui/xui.log
```

#### ❌ Certificate Auto-Renewal Not Working

```bash
Error: Certificate expired
Solution:
  # Verify certbot is installed
  which certbot
  
  # Check renewal configuration
  sudo cat /etc/cron.d/certbot
  
  # Manual renewal
  sudo certbot renew --force-renewal
  
  # Enable timer
  sudo systemctl enable certbot.timer
```

### Debug Mode

```bash
# Enable debug output
bash -x auto_xray.sh

# Redirect to file for analysis
bash -x auto_xray.sh > debug.log 2>&1
```

---

## 📚 Documentation

### Resources

- **[X-Ray Project](https://xtls.github.io/)** - Official X-Ray documentation
- **[3X-UI Repository](https://github.com/MHSanaei/3x-ui)** - Main 3X-UI project
- **[Let's Encrypt Documentation](https://letsencrypt.org/docs/)** - SSL/TLS certificates
- **[Certbot Docs](https://certbot.eff.org/docs/)** - Certificate management
- **[Bash Scripting Guide](https://www.gnu.org/software/bash/manual/)** - Bash reference

### Related Projects

- [X-Ray VPN Panel](https://github.com/MHSanaei/3x-ui)
- [TECSO VPN Solutions](https://github.com/Tecso-Dev)
- [SSH Tunneling Tools](https://github.com/sobhanaz/MtProto-Telegram-proxy-TECSO)

---

## 🤝 Contributing

We welcome contributions from the community! Whether it's bug fixes, feature enhancements, or documentation improvements.

### How to Contribute

1. **Fork** this repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### Contribution Guidelines

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines on:
- Code style and standards
- Commit message conventions
- Testing requirements
- Pull request process

---

## 📜 License

This project is licensed under the **GNU General Public License v3.0** - see [LICENSE](LICENSE) file for details.

### License Highlights
- ✅ Free to use, modify, and distribute
- ✅ Must include license and copyright notice
- ✅ Changes must be documented
- ✅ No warranty provided
- ✅ Same license required for derivatives

---

## 👤 Author

**Sobhan Azimzadeh**

- 🌐 Website: [https://tecso.team](https://tecso.team)
- 💼 LinkedIn: [linkedin.com/in/sobhan-azimzadeh-b956aa234](https://www.linkedin.com/in/sobhan-azimzadeh-b956aa234)
- 💬 Telegram: [@sobhanazimzadeh](https://t.me/sobhanazimzadeh)
- 📧 Email: [contact@tecso.team](mailto:contact@tecso.team)
- 🎯 GitHub: [@sobhanaz](https://github.com/sobhanaz)
- 📱 Instagram: [@sobhan_azimzadeh](https://www.instagram.com/sobhan_azimzadeh)

---

## 💬 Support & Contact

### Need Help?

- **Issues & Bug Reports**: [GitHub Issues](https://github.com/sobhanaz/auto_lunch_3x-ui/issues)
- **Discussions**: [GitHub Discussions](https://github.com/sobhanaz/auto_lunch_3x-ui/discussions)
- **Security Issues**: See [SECURITY.md](SECURITY.md)
- **Email**: [contact@tecso.team](mailto:contact@tecso.team)
- **Telegram**: Quick support via [@sobhanazimzadeh](https://t.me/sobhanazimzadeh)

### FAQ

**Q: Is this script safe to use?**
A: Yes, the script is open-source and thoroughly reviewed. Always audit code before running with root privileges.

**Q: Can I use this with existing 3X-UI installations?**
A: Recommended for fresh deployments. Backup before using on existing systems.

**Q: What if my domain changes?**
A: Reconfigure SSL through certbot or re-run the script with new domain.

**Q: Is commercial use allowed?**
A: Yes, under GPL v3 license terms. Distribute under same license.

---

## 🎯 Project Status

| Status | Information |
|--------|------------|
| **Version** | 1.0.0 |
| **Last Updated** | December 2024 |
| **Maintenance** | Active |
| **Support** | Community & Professional |
| **License** | GNU GPLv3 |
| **Author** | Sobhan Azimzadeh (TECSO) |

---

## 📊 Repository Statistics

[![GitHub stars](https://img.shields.io/github/stars/sobhanaz/auto_lunch_3x-ui?style=social)](https://github.com/sobhanaz/auto_lunch_3x-ui)
[![GitHub forks](https://img.shields.io/github/forks/sobhanaz/auto_lunch_3x-ui?style=social)](https://github.com/sobhanaz/auto_lunch_3x-ui)
[![GitHub watchers](https://img.shields.io/github/watchers/sobhanaz/auto_lunch_3x-ui?style=social)](https://github.com/sobhanaz/auto_lunch_3x-ui)

---

## 🙏 Acknowledgments

- Thanks to the [3X-UI](https://github.com/MHSanaei/3x-ui) project developers
- X-Ray protocol implementation by [XTLS](https://xtls.github.io/)
- Let's Encrypt for free SSL/TLS certificates
- The open-source community for valuable contributions

---

<div align="center">

### ⭐ If this project helped you, please consider giving it a star!

**Built with ❤️ by Sobhan Azimzadeh | CEO @ [TECSO Digital Agency](https://tecso.team)**

[Visit Portfolio](https://tecso.team) • [View Resume](https://cv.tecso.team) • [GitHub](https://github.com/sobhanaz)

</div>



