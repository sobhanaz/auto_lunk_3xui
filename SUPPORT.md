# Support & FAQ

## Quick Help

### 🆘 I need help with...

- [Installation Issues](#installation-issues)
- [SSL Certificate Problems](#ssl-certificate-problems)
- [Configuration Questions](#configuration-questions)
- [Troubleshooting](#troubleshooting)
- [Security Concerns](#security-concerns)

---

## Installation Issues

### Q: "Permission Denied" Error

**A:** Make sure the script has execute permissions:
```bash
chmod +x auto_xray.sh
sudo bash auto_xray.sh
```

### Q: Which Linux distributions are supported?

**A:** The script works best on:
- ✅ Ubuntu 18.04+
- ✅ Debian 10+
- ✅ CentOS/RHEL 7+
- ✅ Other Linux distributions with Bash 4.0+

### Q: Can I run this on Windows?

**A:** Not directly. Use:
- Windows Subsystem for Linux (WSL2)
- Docker
- Virtual machine with Linux

---

## SSL Certificate Problems

### Q: "Domain validation failed" error

**A:** Check:
1. DNS A record points to your server
   ```bash
   nslookup your-domain.com
   dig your-domain.com
   ```

2. Port 80 is accessible
   ```bash
   sudo netstat -tlnp | grep :80
   sudo ufw allow 80/tcp
   ```

3. Firewall isn't blocking ACME
   ```bash
   sudo ufw status
   ```

### Q: Certificate already exists, how do I renew?

**A:** Manually renew:
```bash
sudo certbot renew --force-renewal
```

### Q: How often are certificates renewed?

**A:** Automatically every 60 days. Manual renewal available anytime.

---

## Configuration Questions

### Q: What's the difference between custom parameters?

**A:**
- **SSL Email Domain** - Provider for certificate notifications (gmail.com, outlook.com, etc.)
- **Domain Name** - Your main domain for the panel
- **Username/Password** - Admin credentials for panel login
- **Port** - Where panel listens (1-65535)
- **Web Base Path** - URL path to access panel (e.g., /admin)

### Q: Can I change parameters after installation?

**A:** Yes, edit configuration files or re-run the script:
```bash
sudo bash auto_xray.sh
```

### Q: What port number should I use?

**A:** 
- Avoid 1-1023 (privileged ports need root)
- Avoid 22 (SSH), 80, 443 (reserved)
- Good choices: 8443, 9999, 53747

### Q: Can I use a subdomain?

**A:** Yes!
```
panel.example.com ✅
api.panel.example.com ✅
vpn.example.com ✅
*.example.com ❌ (not supported by Let's Encrypt free tier)
```

---

## Troubleshooting

### Q: The script is very slow

**A:** 
1. Check internet connection speed
2. Ensure ACME servers are accessible
3. Try at different time (ACME servers might be busy)

### Q: How do I check if the service is running?

**A:**
```bash
sudo systemctl status xui
sudo netstat -tlnp | grep 53747
```

### Q: Where are the logs?

**A:**
```bash
# View live logs
sudo journalctl -u xui -f

# View panel logs
sudo tail -f /var/log/xui/xui.log

# View system logs
sudo tail -f /var/log/syslog
```

### Q: How do I backup my configuration?

**A:**
```bash
# Backup
sudo tar -czf xui-backup-$(date +%Y%m%d).tar.gz /etc/xui/

# Restore
sudo tar -xzf xui-backup-20240101.tar.gz -C /
```

### Q: Can I uninstall completely?

**A:**
```bash
sudo systemctl stop xui
sudo systemctl disable xui
sudo rm -rf /etc/xui/
sudo userdel -r xui 2>/dev/null
```

---

## Security Concerns

### Q: Is it safe to use?

**A:** Yes! The script is:
- ✅ Open source (auditable)
- ✅ GPLv3 licensed
- ✅ Uses industry-standard tools
- ✅ No telemetry or data collection
- ✅ Regularly updated

### Q: Should I change default credentials?

**A:** ⚠️ **CRITICAL** - Always change:
```bash
- Default username
- Default password
- Default domain
```

### Q: How do I secure the panel?

**A:**
1. Use strong passwords (12+ characters)
2. Change default credentials
3. Enable firewall
4. Restrict access by IP if possible
5. Enable fail2ban
6. Keep system updated

### Q: What if I forget my admin password?

**A:** You'll need to access the configuration directly:
```bash
sudo nano /etc/xui/config.json
# Find and update the password hash
```

Or reinstall:
```bash
sudo bash auto_xray.sh
```

---

## Connection & Contact

### 📧 Email Support

- **General:** [contact@tecso.team](mailto:contact@tecso.team)
- **Security:** [security@tecso.team](mailto:security@tecso.team)
- **Technical:** [tech@tecso.team](mailto:tech@tecso.team)

### 💬 Telegram

Quick support: [@sobhanazimzadeh](https://t.me/sobhanazimzadeh)

### 🌐 Online Resources

- **Issues:** [GitHub Issues](https://github.com/sobhanaz/auto_lunch_3x-ui/issues)
- **Discussions:** [GitHub Discussions](https://github.com/sobhanaz/auto_lunch_3x-ui/discussions)
- **Documentation:** [README.md](README.md)
- **Security:** [SECURITY.md](SECURITY.md)

### ⏱️ Response Times

- **Critical Issues:** 2-4 hours
- **High Priority:** 24 hours
- **General Questions:** 24-48 hours
- **Feature Requests:** 1 week

---

## Advanced Troubleshooting

### Debug Mode

Enable verbose output:
```bash
bash -x auto_xray.sh 2>&1 | tee debug.log
```

### Check System Requirements

```bash
# Check OS
uname -a
hostnamectl

# Check Bash version
bash --version

# Check internet
curl -I https://google.com

# Check DNS
nslookup your-domain.com
```

### Network Diagnostics

```bash
# Test ACME endpoint
curl -I https://acme-v02.api.letsencrypt.org/

# Test domain resolution
dig your-domain.com +short

# Check ports
sudo netstat -tulpn
sudo ss -tulpn
```

---

## Common Error Messages

| Error | Solution |
|-------|----------|
| `bash: auto_xray.sh: Permission denied` | `chmod +x auto_xray.sh` |
| `Domain validation failed` | Check DNS A record |
| `Port already in use` | Use different port number |
| `certbot not found` | Install certbot: `sudo apt install certbot` |
| `Network unreachable` | Check internet connection |
| `Authentication failed` | Check username/password |

---

## Getting More Help

1. **Read Documentation** - Start with [README.md](README.md)
2. **Check FAQ** - This page covers common issues
3. **Search Issues** - Look for similar problems
4. **Create Issue** - If problem not found
5. **Contact Support** - Email or Telegram

---

<div align="center">

### Can't find what you're looking for?

**[Create a new issue](https://github.com/sobhanaz/auto_lunch_3x-ui/issues/new)** or email: [contact@tecso.team](mailto:contact@tecso.team)

**Last Updated:** December 2024

</div>
