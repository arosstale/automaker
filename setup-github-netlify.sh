#!/bin/bash
# Automaker GitHub + Netlify Auto-Deploy Script

AUTOMAKER_DIR="/home/majinbu/pi-mono-workspace/automaker"
GITHUB_REPO="git@github.com:AutoMaker-Org/automaker.git"
BRANCH="v0.14.0rc-with-netlify"

echo "🚀 Setting up GitHub + Netlify Auto-Deploy for Automaker..."
echo ""

cd "$AUTOMAKER_DIR"

# Check git status
echo "📋 Git Status:"
git status -s
echo ""

# Add Netlify config
echo "📝 Adding Netlify configuration..."
git add netlify.toml .netlifyignore deploy-netlify.sh

# Commit
echo "💾 Committing changes..."
git commit -m "chore: add Netlify deployment configuration

- Add netlify.toml for build settings
- Add .netlifyignore to exclude unnecessary files
- Add deploy-netlify.sh for CLI deployment
- Built and tested: apps/ui/dist ready for deploy

🐺📿 Built by Pi Agent"

# Create branch
echo "🌿 Creating branch: $BRANCH"
git checkout -b "$BRANCH" 2>/dev/null || git checkout "$BRANCH"

# Push to GitHub
echo "📤 Pushing to GitHub..."
git push -u origin "$BRANCH"

echo ""
echo "✅ Complete!"
echo ""
echo "📝 Next Steps:"
echo "   1. Go to https://app.netlify.com"
echo "   2. Click 'Add new site' → 'Import an existing project'"
echo "   3. Connect GitHub"
echo "   4. Select the '$BRANCH' branch"
echo "   5. Configure:"
echo "      Build command: npm run build:packages && npm run build"
echo "      Publish directory: apps/ui/dist"
echo ""
echo "🎉 Every push will auto-deploy!"
