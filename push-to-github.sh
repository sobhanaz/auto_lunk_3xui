#!/bin/bash

# Auto Lunch 3X-UI - GitHub Push Script
# This script automates pushing your project to GitHub

set -e  # Exit on error

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║      🚀 Auto Lunch 3X-UI - GitHub Push Automation 🚀         ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Configuration
REPO_NAME="auto_lunch_3x-ui"
GITHUB_USER="sobhanaz"
COMMIT_MESSAGE="feat: initial release with comprehensive documentation and SEO optimization"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Step 1: Navigate to project
echo "📁 Step 1: Navigating to project directory..."
PROJECT_DIR="/Users/macbook/Downloads/sobhan/auto_lunch_3x-ui-main"

if [ ! -d "$PROJECT_DIR" ]; then
    echo -e "${RED}❌ Error: Project directory not found at $PROJECT_DIR${NC}"
    exit 1
fi

cd "$PROJECT_DIR"
echo -e "${GREEN}✅ Project directory found${NC}"
echo ""

# Step 2: Check if git is installed
echo "🔧 Step 2: Checking Git installation..."
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ Error: Git is not installed${NC}"
    exit 1
fi

git --version
echo -e "${GREEN}✅ Git is installed${NC}"
echo ""

# Step 3: Configure Git user (if not already done)
echo "👤 Step 3: Configuring Git user..."
read -p "Enter your Git name (default: Sobhan Azimzadeh): " git_name
git_name=${git_name:-"Sobhan Azimzadeh"}

read -p "Enter your Git email (default: contact@tecso.team): " git_email
git_email=${git_email:-"contact@tecso.team"}

git config user.name "$git_name"
git config user.email "$git_email"

echo -e "${GREEN}✅ Git configured: $git_name <$git_email>${NC}"
echo ""

# Step 4: Initialize Git repository
echo "🔄 Step 4: Initializing Git repository..."
if [ ! -d ".git" ]; then
    git init
    echo -e "${GREEN}✅ Git repository initialized${NC}"
else
    echo -e "${YELLOW}⚠️  Git repository already exists${NC}"
fi
echo ""

# Step 5: Remove old remote if exists
echo "🔗 Step 5: Configuring remote repository..."
git remote remove origin 2>/dev/null || true

# Step 6: Add GitHub remote
read -p "Enter your GitHub username (default: sobhanaz): " github_user
github_user=${github_user:-"sobhanaz"}

GITHUB_URL="git@github.com:${github_user}/${REPO_NAME}.git"
git remote add origin "$GITHUB_URL"

echo -e "${GREEN}✅ Remote repository configured${NC}"
echo "Repository URL: $GITHUB_URL"
echo ""

# Step 7: Verify files exist
echo "📋 Step 7: Verifying project files..."
required_files=(
    "README.md"
    "CONTRIBUTING.md"
    "SECURITY.md"
    "LICENSE"
    "auto_xray.sh"
)

missing_files=0
for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✅${NC} $file"
    else
        echo -e "${RED}❌${NC} $file - MISSING"
        missing_files=$((missing_files + 1))
    fi
done

if [ $missing_files -gt 0 ]; then
    echo -e "${RED}❌ Error: Some required files are missing${NC}"
    exit 1
fi

echo -e "${GREEN}✅ All required files present${NC}"
echo ""

# Step 8: Show files to be committed
echo "📦 Step 8: Files to be committed:"
echo ""
git status --short || true
echo ""

# Step 9: Ask for confirmation
echo -e "${YELLOW}⚠️  Please review files above${NC}"
read -p "Do you want to proceed with committing? (y/N): " confirm
if [[ $confirm != [yY] ]]; then
    echo "❌ Aborted"
    exit 1
fi
echo ""

# Step 10: Stage all files
echo "📤 Step 9: Staging all files..."
git add .
echo -e "${GREEN}✅ Files staged${NC}"
echo ""

# Step 11: Create commit
echo "💾 Step 10: Creating commit..."
git commit -m "$COMMIT_MESSAGE" || {
    echo -e "${YELLOW}⚠️  Nothing new to commit or commit already exists${NC}"
}
echo -e "${GREEN}✅ Commit created${NC}"
echo ""

# Step 12: Push to GitHub
echo "🚀 Step 11: Pushing to GitHub..."
echo -e "${YELLOW}⚠️  This may prompt for SSH/HTTPS authentication${NC}"
echo ""

git push -u origin main 2>&1 || {
    error_code=$?
    echo ""
    echo -e "${RED}❌ Push failed with error code: $error_code${NC}"
    echo ""
    echo "Troubleshooting tips:"
    echo "1. Check SSH key is set up: ssh -T git@github.com"
    echo "2. Or use HTTPS: git remote set-url origin https://github.com/${github_user}/${REPO_NAME}.git"
    echo "3. Create repository on GitHub first: https://github.com/new"
    exit 1
}

echo ""
echo -e "${GREEN}✅ Successfully pushed to GitHub!${NC}"
echo ""

# Step 13: Display summary
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                  ✅ PUSH SUCCESSFUL ✅                        ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "📊 Repository Information:"
echo "   URL: https://github.com/${github_user}/${REPO_NAME}"
echo "   Remote: $GITHUB_URL"
echo "   Branch: main"
echo ""
echo "📝 Next Steps:"
echo "   1. Visit: https://github.com/${github_user}/${REPO_NAME}"
echo "   2. Configure repository settings:"
echo "      - Add description"
echo "      - Add topics/tags"
echo "      - Add website link"
echo "      - Enable discussions"
echo "   3. Share your project!"
echo ""
echo "📚 Documentation:"
echo "   - See GITHUB_SETUP_SEO.md for SEO tips"
echo "   - See README.md for complete documentation"
echo "   - See CONTRIBUTING.md for contribution guidelines"
echo ""
echo "🌐 Your Links:"
echo "   Website: https://tecso.team"
echo "   Email: contact@tecso.team"
echo "   Telegram: @sobhanazimzadeh"
echo ""
echo -e "${GREEN}Thank you for using this automation script!${NC}"
echo ""
