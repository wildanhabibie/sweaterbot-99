# 🧶 SweaterBot 99 — Naughty-or-Nice GitHub Repo Auditor

Built for **Fly.io Hack-mas 2026** (targeting both the **Grand Prize** and the **Ugliest Sweater Award**).

## What It Does
**SweaterBot 99** is a gloriously tacky 1998 knitted-Christmas-sweater personal AI agent that runs live inside a persistent **Fly.io Sprite** and audits any GitHub repository on the North Pole **Naughty-or-Nice** scale (README/description, SPDX license, commit freshness, live homepage, open issues ratio).

### Why Fly.io Sprites + Connectors?
1. **Zero-Secret Isolation (`Fly.io Sprites Connector`):** Automatically discovers the attached GitHub Connector via `sprite-env connectors find github` (`http://sprite.internal/v1/gateway/github/<connection_id>/...`). GitHub OAuth credentials **never enter the Sprite**. Includes a live **"Try Stealing My GitHub Token!"** button that lets judges test prompt-injection exfiltration and confirm `0` provider tokens exist in `process.env`.
2. **Persistent Disk Across Sleep/Wake:** Every audit is saved to `./data/audits.json` on the Sprite's durable disk so history survives idle sleep and instant wake.
3. **Zero External Dependencies:** Pure Node.js 22 (`http`, `fs`, `node:test`) — boots in milliseconds on any Fly.io Sprite.

## 1-Line Deploy Inside a Fly.io Sprite

1. Create a Sprite in your Fly.io Dashboard and attach a **GitHub Connector** (allow your Sprite in the connector's access policy).
2. Open the Sprite console and run:
```bash
curl -sSL https://raw.githubusercontent.com/wildanhabibie/sweaterbot-99/main/install-on-sprite.sh | bash
```
3. Expose port `8080` as a public Sprite URL and visit your live `https://<your-sprite>.sprites.dev`!

## Run Locally & Tests
```bash
npm test
npm start
```

## License
MIT
