#!/bin/bash
# Automaker Netlify Deploy Script

AUTOMAKER_DIR="/home/majinbu/pi-mono-workspace/automaker"
SITE_NAME="automaker-studio"
TEAM_NAME=""

cd "$AUTOMAKER_DIR"

echo "🚀 Deploying Automaker to Netlify..."
echo ""

# Check if linked to Netlify
if [ ! -d .netlify ]; then
  echo "📋 Setting up Netlify connection..."
  netlify init
fi

# Build
echo "🔨 Building Automaker..."
npm run build:packages
npm run build

# Deploy
echo "📤 Deploying to Netlify..."
if [ -z "$TEAM_NAME" ]; then
  netlify deploy --prod --dir=apps/ui/dist --site="$SITE_NAME"
else
  netlify deploy --prod --dir=apps/ui/dist --site="$SITE_NAME" --team="$TEAM_NAME"
fi

echo ""
echo "✅ Deploy complete!"
echo ""
echo "🌐 Your Automaker instance is live!"
