#!/bin/bash

echo "🚀 Setting up brennan.fit repository..."
echo ""

# Check if we have the brennanfit remote
if ! git remote get-url brennanfit &>/dev/null; then
    echo "Adding brennan.fit remote..."
    git remote add brennanfit https://github.com/BrennanLup/brennan.fit.git
fi

echo "📦 Pushing code to brennan.fit..."
echo ""

# Push main branch
echo "⬆️  1/3 Pushing main branch..."
git push brennanfit main:main --force 2>&1

# Push feature branch  
echo "⬆️  2/3 Pushing feature branch..."
git push brennanfit cursor/video-deconstruction-app-a398:cursor/video-deconstruction-app-a398 --force 2>&1

# Push GitHub Pages
echo "⬆️  3/3 Pushing GitHub Pages..."
git push brennanfit gh-pages:gh-pages --force 2>&1

echo ""
echo "✅ Code pushed!"
echo ""
echo "📋 Next steps:"
echo "1. Go to: https://github.com/BrennanLup/brennan.fit/settings/pages"
echo "2. Under 'Build and deployment':"
echo "   - Source: Deploy from a branch"
echo "   - Branch: gh-pages"
echo "   - Folder: / (root)"
echo "3. Click 'Save'"
echo ""
echo "🌐 Your site will be live at: https://brennanlup.github.io/brennan.fit/"
echo "⏱️  Takes 1-2 minutes to deploy"
