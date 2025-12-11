# Contributing to Auto Lunch 3X-UI

Thank you for your interest in contributing to **Auto Lunch 3X-UI**! We appreciate your time and effort to help make this project better. This document provides guidelines and instructions for contributing.

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Ways to Contribute](#ways-to-contribute)
- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [Commit Message Guidelines](#commit-message-guidelines)
- [Pull Request Process](#pull-request-process)
- [Coding Standards](#coding-standards)
- [Testing Guidelines](#testing-guidelines)
- [Documentation](#documentation)
- [Reporting Issues](#reporting-issues)
- [Feature Requests](#feature-requests)
- [Community](#community)

---

## 🤝 Code of Conduct

We are committed to providing a welcoming and inclusive environment for all contributors. Please be respectful and professional in all interactions.

### Our Commitment

- **Respectful Communication** - Be kind and respectful to all contributors
- **Inclusive Environment** - Welcome contributions from all backgrounds
- **Constructive Feedback** - Provide helpful and actionable feedback
- **Professional Conduct** - Maintain professional standards in discussions

### Unacceptable Behavior

- Harassment, discrimination, or abusive language
- Personal attacks or insults
- Trolling or intentionally disruptive behavior
- Any form of discrimination based on protected characteristics

### Reporting Issues

If you experience or witness unacceptable behavior, please report it to the maintainers at [contact@tecso.team](mailto:contact@tecso.team).

---

## 🎯 Ways to Contribute

### 1. Report Bugs
Found a bug? Help us fix it! See [Reporting Issues](#reporting-issues) for details.

### 2. Suggest Features
Have an idea for improvement? We'd love to hear it! See [Feature Requests](#feature-requests) for details.

### 3. Write Documentation
Help improve our documentation, tutorials, and examples.

### 4. Fix Bugs
Browse our [open issues](https://github.com/sobhanaz/auto_lunch_3x-ui/issues) and contribute fixes.

### 5. Implement Features
Take on a feature request or suggest a new enhancement.

### 6. Code Review
Review pull requests and provide constructive feedback.

### 7. Share Knowledge
Write blog posts, tutorials, or examples about the project.

---

## 🚀 Getting Started

### Prerequisites

- Git installed on your system
- GitHub account
- Basic knowledge of bash scripting
- Understanding of Linux/Unix systems

### Fork the Repository

1. Visit [Auto Lunch 3X-UI Repository](https://github.com/sobhanaz/auto_lunch_3x-ui)
2. Click the **Fork** button in the top-right corner
3. This creates a personal copy of the repository

### Clone Your Fork

```bash
# Clone your forked repository
git clone https://github.com/YOUR_USERNAME/auto_lunch_3x-ui.git

# Navigate to the project directory
cd auto_lunch_3x-ui

# Add upstream remote (original repository)
git remote add upstream https://github.com/sobhanaz/auto_lunch_3x-ui.git

# Verify remotes
git remote -v
# Output:
# origin    https://github.com/YOUR_USERNAME/auto_lunch_3x-ui.git (fetch)
# origin    https://github.com/YOUR_USERNAME/auto_lunch_3x-ui.git (push)
# upstream  https://github.com/sobhanaz/auto_lunch_3x-ui.git (fetch)
# upstream  https://github.com/sobhanaz/auto_lunch_3x-ui.git (push)
```

---

## 🔧 Development Setup

### Environment Setup

```bash
# Update system packages
sudo apt update && sudo apt upgrade -y

# Install required tools
sudo apt install -y \
  git \
  curl \
  wget \
  vim \
  shellcheck \
  bash-completion

# Install ShellCheck (for bash linting)
sudo apt install -y shellcheck
```

### Testing Your Changes

```bash
# Navigate to project directory
cd auto_lunch_3x-ui

# Run ShellCheck for code quality
shellcheck auto_xray.sh

# Test the script (dry-run if possible)
bash -n auto_xray.sh  # Syntax check

# Run the script in debug mode
bash -x auto_xray.sh
```

### Creating a Branch

```bash
# Keep main branch updated
git fetch upstream
git rebase upstream/main

# Create a new feature branch
git checkout -b feature/your-feature-name

# Or for bug fixes
git checkout -b fix/bug-description

# Or for documentation
git checkout -b docs/documentation-update
```

---

## 📝 Commit Message Guidelines

### Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- `feat` - New feature
- `fix` - Bug fix
- `docs` - Documentation changes
- `style` - Code style changes (formatting, semicolons, etc.)
- `refactor` - Code refactoring without feature/bug changes
- `perf` - Performance improvements
- `test` - Adding or updating tests
- `chore` - Build process, dependencies, etc.
- `ci` - CI/CD configuration changes

### Scope

Specify what part of the codebase is affected:
- `core` - Main script (auto_xray.sh)
- `config` - Configuration files
- `docs` - Documentation
- `ci` - CI/CD files
- `readme` - README file

### Subject

- Use imperative mood ("add feature" not "added feature")
- Capitalize the subject line
- Do not end with a period
- Limit to 50 characters
- Be descriptive but concise

### Body

- Explain what and why, not how
- Wrap at 72 characters
- Separate from subject with a blank line
- Reference issues if applicable

### Footer

```
Closes #123
Fixes #456
Related-to #789
Breaking-Change: description
```

### Examples

**Good Commit Message:**
```
feat(core): add support for wildcard domain certificates

Add support for wildcard domains in SSL certificate generation.
This allows users to install a single certificate for all
subdomains under a domain.

Closes #42
```

**Another Example:**
```
fix(core): correct port validation logic

Fix issue where port numbers greater than 65535 were accepted.
Add proper validation range checking for ports 1-65535.

Fixes #18
```

---

## 🔄 Pull Request Process

### Before Creating a PR

1. **Update your branch**
   ```bash
   git fetch upstream
   git rebase upstream/main
   ```

2. **Run tests and checks**
   ```bash
   shellcheck auto_xray.sh
   bash -n auto_xray.sh
   ```

3. **Verify your changes**
   - Test on a clean system if possible
   - Document any breaking changes
   - Update README if necessary

### Creating a Pull Request

1. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

2. **Create PR on GitHub**
   - Go to your fork on GitHub
   - Click "New Pull Request"
   - Select `main` branch as base
   - Fill in the PR template

### PR Title Format

```
[Type]: Brief description of changes

Examples:
[Feature]: Add support for IPv6 certificates
[Fix]: Resolve DNS resolution timeout issue
[Docs]: Update installation guide with troubleshooting
```

### PR Description Template

```markdown
## Description
Brief description of changes.

## Related Issue
Closes #123

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Changes Made
- Change 1
- Change 2
- Change 3

## Testing
Describe how to test these changes.

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-reviewed my changes
- [ ] Commented complex areas
- [ ] Updated documentation
- [ ] No new warnings generated
- [ ] Tests pass locally
```

### PR Review Process

1. **Initial Review** - Maintainers review your PR
2. **Feedback** - You may receive feedback or requests for changes
3. **Revisions** - Make requested changes and push updates
4. **Approval** - Once approved, your PR will be merged

### PR Status Checks

Ensure all checks pass:
- ✅ ShellCheck (code quality)
- ✅ Syntax validation
- ✅ CI/CD pipeline
- ✅ Code review approval

---

## 🎨 Coding Standards

### Bash Scripting Standards

#### 1. Shebang and Header

```bash
#!/bin/bash

# Script Name: auto_xray.sh
# Description: Automated X-Ray panel deployment script
# Author: Sobhan Azimzadeh
# Version: 1.0.0
# License: GNU GPLv3
```

#### 2. Function Structure

```bash
# Function names in snake_case
# Add descriptive comments
function validate_domain() {
    # Description of what function does
    local domain="$1"
    
    # Function logic
    if [[ "$domain" =~ ^[a-zA-Z0-9.-]+$ ]]; then
        return 0
    else
        return 1
    fi
}
```

#### 3. Variable Naming

```bash
# Use UPPERCASE for constants
readonly DEFAULT_PORT=53747
readonly CONFIG_DIR="/etc/xui"

# Use lowercase_with_underscores for variables
local_config_path="$HOME/.xui"
user_domain="example.com"
```

#### 4. Error Handling

```bash
# Always check command success
if ! command -v certbot &> /dev/null; then
    echo "Error: certbot not found" >&2
    return 1
fi

# Use error messages on stderr
echo "Error: Invalid domain" >&2

# Use exit codes appropriately
exit 1  # Error
exit 0  # Success
```

#### 5. Quoting and Escaping

```bash
# Always quote variables
file_path="$user_input"
command "$file_path"

# Use [[ ]] instead of [ ]
if [[ -f "$file" ]]; then
    # code
fi

# Avoid unnecessary escaping
name="John"  # Not "John\"
```

#### 6. Code Comments

```bash
# Good: explains WHY
# We validate the domain first to ensure ACME validation will succeed
validate_domain "$domain"

# Bad: states obvious
# Validate domain
validate_domain "$domain"

# Use TODO for future work
# TODO: Add support for wildcard domains in future version
```

#### 7. ShellCheck Compliance

```bash
# All code must pass ShellCheck
# Common checks:
# - SC2086: Double quote to prevent globbing
# - SC2181: Check exit code of command
# - SC2046: Quote to prevent word splitting

# Run ShellCheck
shellcheck auto_xray.sh
```

---

## 🧪 Testing Guidelines

### Manual Testing

```bash
# Test 1: Syntax validation
bash -n auto_xray.sh

# Test 2: Dry-run (if supported)
bash auto_xray.sh --dry-run

# Test 3: Debug mode
bash -x auto_xray.sh

# Test 4: ShellCheck analysis
shellcheck auto_xray.sh
```

### Test Scenarios

1. **Fresh Installation** - Test on clean system
2. **Upgrade Path** - Test updating from previous version
3. **Error Cases** - Test with invalid inputs
4. **Edge Cases** - Test boundary conditions
5. **Security** - Test with various domain/port values

### Test Documentation

Document your testing process:
- Systems tested on
- Test steps and results
- Any issues encountered
- Screenshots if applicable

---

## 📚 Documentation

### Documentation Standards

1. **README.md** - Main project documentation
2. **CONTRIBUTING.md** - This file, contribution guidelines
3. **SECURITY.md** - Security policy and vulnerability reporting
4. **CHANGELOG.md** - Version history and changes
5. **Code Comments** - Inline documentation

### Documentation Updates

When making changes that affect functionality:

```markdown
1. Update README.md with new features/parameters
2. Add examples if introducing new options
3. Update CHANGELOG.md
4. Add inline code comments for complex logic
5. Update any affected troubleshooting sections
```

### Example Documentation

```bash
# Good documentation example:

# Download Let's Encrypt certificate using ACME protocol
# Validates domain ownership and installs certificate
# Arguments:
#   $1 - Domain name (required)
#   $2 - Email for notifications (required)
# Returns:
#   0 on success, 1 on failure
function install_acme_certificate() {
    local domain="$1"
    local email="$2"
    
    # Implementation...
}
```

---

## 🐛 Reporting Issues

### How to Report a Bug

1. **Check Existing Issues** - Search to avoid duplicates
2. **Create New Issue** - Provide detailed information

### Bug Report Template

```markdown
## Description
Describe the bug clearly and concisely.

## Reproduction Steps
1. Step 1
2. Step 2
3. Step 3

## Expected Behavior
What should happen?

## Actual Behavior
What actually happened?

## System Information
- OS: Ubuntu 20.04
- Bash Version: 5.0
- Script Version: 1.0.0

## Error Messages
Paste any error messages or logs.

## Additional Context
Any other relevant information.
```

### Issue Labels

- `bug` - Bug report
- `enhancement` - Feature request
- `documentation` - Documentation improvement
- `help-wanted` - Need assistance
- `good-first-issue` - Good for new contributors

---

## 💡 Feature Requests

### Suggesting Features

1. **Check Discussions** - See if already discussed
2. **Create Issue** - Use feature request template

### Feature Request Template

```markdown
## Description
Describe the feature and its use case.

## Problem It Solves
What problem does this solve?

## Proposed Solution
How would you implement this?

## Alternatives Considered
Any alternative approaches?

## Additional Context
Any other relevant information.
```

### Feature Evaluation Criteria

Features should:
- Align with project goals
- Not add unnecessary complexity
- Be maintainable long-term
- Have clear use cases
- Include documentation

---

## 👥 Community

### Getting Help

- **GitHub Issues** - Report bugs and request features
- **GitHub Discussions** - Ask questions and discuss ideas
- **Telegram** - Quick chat via [@sobhanazimzadeh](https://t.me/sobhanazimzadeh)
- **Email** - [contact@tecso.team](mailto:contact@tecso.team)

### Community Resources

- **Issues List** - [github.com/sobhanaz/auto_lunch_3x-ui/issues](https://github.com/sobhanaz/auto_lunch_3x-ui/issues)
- **Discussions** - [github.com/sobhanaz/auto_lunch_3x-ui/discussions](https://github.com/sobhanaz/auto_lunch_3x-ui/discussions)
- **Releases** - [github.com/sobhanaz/auto_lunch_3x-ui/releases](https://github.com/sobhanaz/auto_lunch_3x-ui/releases)

### Contributors

Recognition given to all contributors:
- Listed in README
- Credited in release notes
- Community appreciation

---

## 📖 Additional Resources

- [GitHub Flow Guide](https://guides.github.com/introduction/flow/)
- [Conventional Commits](https://www.conventionalcommits.org/)
- [Bash Style Guide](https://google.github.io/styleguide/shellstyle.html)
- [ShellCheck](https://www.shellcheck.net/)

---

## ✨ Thank You!

Your contributions make this project better. Thank you for taking the time to contribute!

### Recognition

Contributors are recognized in:
- Repository README
- Release notes
- GitHub contributors page
- Project documentation

---

<div align="center">

**Happy Contributing! 🚀**

If you have questions, feel free to reach out:
- 💬 Telegram: [@sobhanazimzadeh](https://t.me/sobhanazimzadeh)
- 📧 Email: [contact@tecso.team](mailto:contact@tecso.team)

Built with ❤️ by Sobhan Azimzadeh

</div>
