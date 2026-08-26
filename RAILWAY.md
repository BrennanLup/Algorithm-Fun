# Deploy to Railway

This app is set up as a **single Railway service**: Flask serves the React UI and the `/api` endpoints.

## Deploy from GitHub (recommended)

1. Open [https://railway.app/new](https://railway.app/new) and sign in with GitHub.
2. Choose **Deploy from GitHub repo**.
3. Select `BrennanLup/Algorithm-Fun`.
4. Set the service to use the `cursor/video-deconstruction-app-a398` branch (or `main` after merge).
5. Railway will use the root `Dockerfile` and `railway.toml`.
6. After the first deploy succeeds, open the public URL from **Settings → Networking → Generate domain**.

Your live app will look like:

`https://<your-service>.up.railway.app`

## Settings that matter

- **Health check**: `/api/health`
- **Port**: Railway injects `PORT`; gunicorn binds to it automatically
- **Timeout**: video analysis runs in a background job so the HTTP request does not hang
- **Memory**: Whisper needs room. Use at least **2 GB RAM** on the service (Hobby/Pro). The free trial may OOM on first transcription.

## First request

The first analysis downloads the Whisper `base` model (~140 MB). Later requests reuse it in memory.

## Custom domain (brennan.fit)

In Railway:

1. Service → **Settings → Networking → Custom Domain**
2. Add `brennan.fit` and `www.brennan.fit`
3. Point DNS to the values Railway shows

## Local production-style run

```bash
cd frontend && npm ci && npm run build && cd ..
cd backend
pip install -r requirements.txt gunicorn
PORT=8080 gunicorn app:app --bind 0.0.0.0:8080 --timeout 600 --workers 1 --threads 4
```

Then open http://localhost:8080
