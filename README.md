# Fleet Guardian: dashboard

Single-page React + Tailwind + Leaflet dashboard (no build step, libraries load from CDNs). Black, blue and white
theme with a dark mode.

Sign in with the demo login (username `admin`, password `admin`). It is a front-end gate hard-coded in `index.html`, so anyone can read it: it is for the demo only and is not real security.

Pages: **Cabs** (filters, cab cards with state, platform and today's earnings, map, details drawer, geofence drawing, time machine),
**Business** (profit and KPIs, platform comparison, recommendations, profit by cab, demand by hour, latest trips),
**Fleet planning** (fuel type, body type and model comparison with payback, a best-next-purchase card, a what-if calculator),
**Forecast**, **Drivers** (scorecards, leaderboard, trip replay), **Maintenance**, **Alerts** and **City events**.
Header: fleet **Report** (printable) and a light/dark switch. All trip, fare and rating data comes from the simulator.

Platform names are plain text badges. If you have the right to use their logos, see `logos/README.txt`.

## Run locally
```bash
./serve.sh        # http://localhost:5173
```
Start the backend (`http://localhost:8080` by default) and the simulator first. The page shows a clear message if it
cannot reach the backend, and falls back to polling if WebSockets are blocked.

## Configure
Edit `config.js`:
```js
window.FG_CONFIG = { API_BASE: "http://localhost:8080", API_TOKEN: "" };
```
`API_BASE` is the backend URL (for example your Condense ingress URL). The backend must list this page's origin in its
`CORS_ORIGINS`. `API_TOKEN` is only needed if you set `API_TOKEN` on the backend; anything in this file is public.

Deploying to Vercel is a later step: it is a static site, so the project root is this folder with no build command.

Map data © OpenStreetMap contributors.
