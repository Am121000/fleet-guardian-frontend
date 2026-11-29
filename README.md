# Fleet Guardian AI: dashboard

## In plain words

**Fleet Guardian AI is a live control room for a cab fleet.** A cab owner with 10 to 200 cars on Uber, Ola, Rapido or Namma Yatri sees
every cab on a map, gets an early warning before an engine overheats or a tyre fails, sees which drivers need coaching, and learns
which cars and which platform actually earn money, including which car to buy next.

It is built for the **Configure 2026 Mobility Hackathon** on **Condense** (real-time Kafka platform). Telemetry flows through
Condense, our own apps process it there, and a web dashboard shows the result.

> **All data is simulated.** Fares, platform fees, car prices, ratings and city events are invented assumptions, not real
> platform or vehicle data.

![Architecture](docs/architecture.svg)

**Live dashboard:** https://fleet-guardian-frontend.vercel.app/ (sign-in details are in the hackathon submission)

### The three repositories

| Repo | What it does | Runs on |
|---|---|---|
| [fleet-guardian-simulator](https://github.com/Am121000/fleet-guardian-simulator) | Generates the data: cab fleet on Bengaluru roads, trips, city events. Also the enrichment stage that reads Condense's Data Simulator | Condense (custom app) |
| [fleet-guardian-backend](https://github.com/Am121000/fleet-guardian-backend) | Reads the stream, scores risk, forecasts, tracks trips and profit, serves the API | Condense (custom app) |
| **fleet-guardian-frontend** (this repo) | The dashboard owners and drivers see | Vercel |

### How the data moves
1. Condense's native **Data Simulator** publishes fleet telemetry to a Kafka topic.
2. Our **enricher** (in the simulator repo) reads it, adds fleet and location context, turns the truck packets into cab packets
   (keeping car-relevant signals, dropping truck-only values) and publishes to a second topic. The same app also publishes our
   simulated cab trips and city events.
3. Our **backend** consumes that topic, scores risk, forecasts overheating and fuel, tracks trips and platform fees, and serves a
   REST and WebSocket API through Condense's HTTPS ingress.
4. The **dashboard** on Vercel calls that API and updates live.

---
## This repo: the dashboard

A single-page React + Tailwind + Leaflet app (no build step, libraries load from CDNs). Black, blue and white theme with a dark
mode. It works on phones, tablets and desktops: on small screens the navigation becomes a bottom bar and the map sits above the cab list.

**Sign-in** is a client-side demo gate: only a hash of the demo account is stored in `index.html`, never the plain text. It keeps
casual visitors out of a demo and is **not real security**. The sign-in details are in the hackathon submission.

### Pages
**Cabs** (filters, cab cards with state, platform and today's earnings, map, details drawer, geofence drawing, time machine),
**Business** (profit and KPIs, platform comparison, recommendations, profit by cab, demand by hour, latest trips),
**Fleet planning** (fuel type, body type and model comparison with payback, a best-next-purchase card, a what-if calculator),
**Forecast**, **Drivers** (scorecards, leaderboard, trip replay), **Maintenance**, **Alerts** and **City events**.
**Ask Fleet Guardian** (chat button, bottom right) is a small rule-based helper, not an AI model. It answers basic questions about the app and the live fleet, sends
questions about one area to that page with a link (deep links like `#business` also work), and for anything complex offers a name-and-email form so a person can reply.
Header: a printable fleet **Report** and a light/dark switch. When the data service is unreachable the pages say so plainly
and keep showing the last data.

Platform names are plain text badges. If you have the right to use their logos, see `logos/README.txt`.

## Run locally
```bash
./serve.sh        # http://localhost:5173
```
Start the backend (`http://localhost:8080` by default) and the simulator first. The page falls back to polling if WebSockets are blocked.

## Configure
Edit `config.js`:
```js
window.FG_CONFIG = { API_BASE: "http://localhost:8080", API_TOKEN: "" };
```
`API_BASE` is the backend address (for example your Condense ingress URL, no trailing slash). The backend must list this page's
origin in its `CORS_ORIGINS`. `API_TOKEN` is only needed if you set `API_TOKEN` on the backend; anything in this file is public.

## Deploy on Vercel
Import this repo in Vercel (framework preset **Other**). `vercel.json` runs `sh build.sh`, which writes `config.js` from
environment variables. Set in Project Settings, Environment Variables:

| Variable | Meaning |
|---|---|
| `API_BASE` | backend address, for example `https://app.condense.io/<your-app-path>` (https, no trailing slash) |
| `LOGOS` | `true` to show logo files from `logos/` (default false) |
| `API_TOKEN` | only if the backend sets `API_TOKEN` |

Redeploy after changing a variable. The backend must be served over https (a page on https cannot call an http backend).

Map data © OpenStreetMap contributors.
