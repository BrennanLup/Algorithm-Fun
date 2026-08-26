# Push this app to BrennanLup/brennan.fit

The Cloud Agent can only push to `Algorithm-Fun`. `brennan.fit` is empty until you push from your GitHub account.

From a machine where you are logged into GitHub:

```bash
git clone -b cursor/video-deconstruction-app-a398 https://github.com/BrennanLup/Algorithm-Fun.git brennan-fit-src
cd brennan-fit-src
git remote add brennanfit https://github.com/BrennanLup/brennan.fit.git
git push -u brennanfit cursor/video-deconstruction-app-a398:main
```

Then deploy Railway from **BrennanLup/brennan.fit**, not Algorithm-Fun.

https://railway.app/new
