# 🎯 How to Deploy to brennan.fit

## Option 1: Quick Deploy (Recommended)

From your local machine with GitHub access, run these commands:

```bash
# Clone this repo locally
git clone https://github.com/BrennanLup/Algorithm-Fun.git
cd Algorithm-Fun

# Add brennan.fit as a remote
git remote add brennanfit https://github.com/BrennanLup/brennan.fit.git

# Push all branches
git push brennanfit main:main --force
git push brennanfit cursor/video-deconstruction-app-a398:main --force
git push brennanfit gh-pages:gh-pages --force
```

## Option 2: Enable Pages on Current Algorithm-Fun Repo

The demo is already deployed at the Algorithm-Fun repo, just enable Pages:

1. Go to: https://github.com/BrennanLup/Algorithm-Fun/settings/pages
2. Under "Build and deployment":
   - Source: **Deploy from a branch**
   - Branch: **gh-pages**
   - Folder: **/ (root)**
3. Click **Save**

**Live URL**: https://brennanlup.github.io/Algorithm-Fun/

---

## Option 3: Give Cloud Agent Access

To let me push directly:

1. Go to: https://github.com/BrennanLup/brennan.fit/settings/access
2. Click "Collaborators"
3. Add: `cursor[bot]` with Write access

Then tell me "access granted" and I'll push everything!

---

## What Gets Deployed

✅ Complete video deconstruction web app
✅ Backend: Python Flask + yt-dlp + OpenCV + Whisper
✅ Frontend: React + Vite
✅ Instagram reel analysis demo page
✅ All documentation and setup scripts

**The demo page shows the analysis of your Instagram reel with 10 shots!**
