#!/bin/bash

echo "🚀 Migrating to brennan.fit repository..."
echo ""

# Check if new repo exists
if ! git ls-remote https://github.com/BrennanLup/brennan.fit &>/dev/null; then
    echo "❌ Repository https://github.com/BrennanLup/brennan.fit doesn't exist yet!"
    echo ""
    echo "Please create it first:"
    echo "1. Go to: https://github.com/new"
    echo "2. Repository name: brennan.fit"
    echo "3. Make it Public"
    echo "4. Do NOT initialize with README"
    echo "5. Click 'Create repository'"
    echo ""
    echo "Then run this script again!"
    exit 1
fi

echo "✅ Repository exists!"
echo ""

# Get current branch
CURRENT_BRANCH=$(git branch --show-current)

# Add new remote
echo "📡 Adding new remote..."
git remote add brennanfit https://github.com/BrennanLup/brennan.fit.git 2>/dev/null || git remote set-url brennanfit https://github.com/BrennanLup/brennan.fit.git

# Push main branch
echo "⬆️  Pushing main branch..."
git checkout main 2>/dev/null || git checkout -b main
git push brennanfit main

# Push feature branch
echo "⬆️  Pushing feature branch..."
git checkout cursor/video-deconstruction-app-a398
git push brennanfit cursor/video-deconstruction-app-a398

# Push gh-pages for live site
echo "⬆️  Pushing GitHub Pages..."
git checkout gh-pages
git push brennanfit gh-pages

# Return to original branch
git checkout "$CURRENT_BRANCH"

echo ""
echo "✅ Migration complete!"
echo ""
echo "🌐 Your new repository: https://github.com/BrennanLup/brennan.fit"
echo "📱 Live site (after enabling Pages): https://brennanlup.github.io/brennan.fit/"
echo ""
echo "Don't forget to:"
echo "1. Enable GitHub Pages at: https://github.com/BrennanLup/brennan.fit/settings/pages"
echo "2. Select 'gh-pages' branch as source"
echo "3. Custom domain: brennan.fit (if you own it)"
