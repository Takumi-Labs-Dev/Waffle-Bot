<div align="center">

<img src="dashboard/public/assets/waffle/brand/waffle-banner.png" width="70%" alt="Waffle" />

# Waffle

### A cozy Discord embed builder

*Build. Preview. Send.*

---

![Node.js](https://img.shields.io/badge/Node.js-24%20LTS-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![Discord.js](https://img.shields.io/badge/Discord.js-v14-5865F2?style=for-the-badge&logo=discord&logoColor=white)
![React](https://img.shields.io/badge/React-19-61DAFB?style=for-the-badge&logo=react&logoColor=black)
![Vite](https://img.shields.io/badge/Vite-8-646CFF?style=for-the-badge&logo=vite&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-ready-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![SQLite](https://img.shields.io/badge/Storage-SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)

</div>

---

## ✦ Overview

Waffle is a Discord embed builder with a live web dashboard and a cozy pixel-art look. Design rich embeds visually, preview them in a Discord-style replica, and send them straight to a channel, all without writing code.

Waffle works in **any server**. Anyone can sign in with Discord, and for each server they can use Waffle only if they own it or have the **Manage Server** (or Administrator) permission there. Waffle checks this with Discord on every request, not just at sign-in. Templates and the Vault are saved per server.

> Waffle was previously called Inari. Your old `inari.db` is copied to `waffle.db` automatically on first start (the old file is never deleted).

---

## ✦ Features

- **Discord OAuth2 sign-in**, with access decided per server (Manage Server or higher)
- **Multi-server**: pick the server at the top, or add Waffle to a new one with one click
- **Live preview** with Dark, Light and AMOLED Discord themes
- **Full embed control**: title, description, author, footer, fields, thumbnail, image, color, timestamp
- **Code block inserter** with a language picker
- **Emoji picker** that loads your real server emojis (animated ones too)
- **JSON import / export** for any Discord embed
- **Templates**: save named embed presets per server and reload them in one click
- **Vault**: keep image URLs per server with live previews (Profiles, Thumbnails, Images)
- **Color palettes**: Waffle, Berries & Leaves, Cozy Cafe, plus a custom picker
- **Desktop / mobile preview** toggle
- **Direct send**: choose the server and channel, then send
- **Persistent storage** in SQLite (templates and vault survive restarts)
- **Coming soon**: History and Settings pages

---

## ✦ Screenshots

*Screenshots show sample data.*

### Sign in
<img src="docs/screenshots/login.png" alt="Waffle sign-in page" />

### Home
<img src="docs/screenshots/home.png" alt="Home page with the server picker" />

### Builder
Edit on the left, see the Discord-style preview on the right, then pick a channel and send.
<img src="docs/screenshots/builder.png" alt="Embed builder with live preview" />

### Templates
Save named embed designs per server and load them back in one click.
<img src="docs/screenshots/templates.png" alt="Templates page" />

### Color palettes
<img src="docs/screenshots/colors.png" alt="Color palettes page" />

### Vault
Keep image URLs per server with live previews.
<img src="docs/screenshots/vault.png" alt="Vault page" />

### When Waffle isn't in a server yet
<img src="docs/screenshots/no-server.png" alt="Prompt to add Waffle to a server" />

### History and Settings (coming soon)
<img src="docs/screenshots/history.png" alt="History page placeholder" width="48%" /> <img src="docs/screenshots/settings.png" alt="Settings page placeholder" width="48%" />

---

## ✦ Tech Stack

| Layer     | Tool                       |
| --------- | -------------------------- |
| Runtime   | Node.js 24 LTS             |
| Bot / API | Discord.js v14 + Express 5 |
| Dashboard | React 19 + Vite 8          |
| Styling   | Tailwind CSS v4            |
| Storage   | SQLite (better-sqlite3)    |
| Auth      | Passport + Discord OAuth2  |
| Hosting   | Docker (one image)         |

Fonts: [Pixelify Sans](https://fonts.google.com/specimen/Pixelify+Sans) (headings and buttons) and [Nunito](https://fonts.google.com/specimen/Nunito) (body), both loaded from Google Fonts.

---

## ✦ Setup

Waffle **runs only in Docker** and is opened on your own computer at **http://localhost:3003**. Running it directly with Node is not supported (the bot refuses to start outside a container).

### Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows, macOS) or Docker Engine with the Compose plugin (Linux), running
- A Discord application with a bot token and OAuth2 enabled
- Git (or use **Code > Download ZIP** on GitHub)

### 1. Get the code

```bash
git clone https://github.com/Takumi-Labs-Dev/Waffle.git
cd Waffle
```

### 2. Set up your Discord application

In the [Developer Portal](https://discord.com/developers/applications), open your application and copy these three values:

| Value                | Where to find it     |
| -------------------- | -------------------- |
| Application ID       | General Information  |
| Bot token            | Bot                  |
| OAuth2 client secret | OAuth2               |

Then go to OAuth2 → Redirects, add this address exactly and save:

```
http://localhost:3003/auth/callback
```

Keep the token and client secret private.

### 3. Start Waffle

**Windows (easiest):**

1. Start Docker Desktop.
2. Double-click `start-waffle.bat`.
3. On the first run, paste the Application ID, bot token and client secret when asked.

The script creates your `.env` file (with a random `SESSION_SECRET`) and runs `docker compose up --build -d`. Later runs keep your `.env`, rebuild and start Waffle. `start-waffle.bat` only launches `start-waffle.ps1`, so keep both files together.

**macOS / Linux / by hand:**

```bash
cp .env.example .env      # on Windows PowerShell: Copy-Item .env.example .env
```

Open `.env` and fill in every `your_..._here` value (`.env.example` explains each one). Generate `SESSION_SECRET` with:

```bash
openssl rand -hex 32
```

Then start it:

```bash
docker compose up --build -d
```

The first build takes a few minutes. The dashboard is built inside the image, so there is nothing else to install.

### 4. Open Waffle

Go to **http://localhost:3003** and click **Sign in with Discord**. Then use **Add Waffle to a server** (top right) to invite the bot to a server you manage, and pick that server in the bar at the top.

The invite only asks for the permissions Waffle needs: View Channel, Send Messages and Embed Links.

> Waffle is published to `127.0.0.1` only, so it can be opened from this computer and not from other devices on your network.

### Everyday commands

Run these in the Waffle folder. Your data lives in `bot/data` and survives rebuilds.

```bash
docker compose ps                 # STATUS should say (healthy)
docker compose logs -f            # watch the bot
docker compose down               # stop
docker compose up --build -d      # start again / apply updates after git pull
```

### Troubleshooting

- **Page does not open:** run `docker compose logs` to see why. A message about `.env` means a value is missing or still a placeholder.
- **Wrong value entered:** edit `.env`, then run `docker compose up -d --force-recreate`.
- **Sign-in fails with a redirect error:** the Redirect in the Developer Portal must be exactly `http://localhost:3003/auth/callback`.
- **Port 3003 is already in use:** set `API_PORT` in `.env` (for example `3010`), change `REDIRECT_URI` and `ALLOWED_ORIGINS` to the same port, add the new redirect in the Developer Portal, then restart.
- **Sign-ins:** they are stored (encrypted) in `bot/data/waffle.db`, so you stay signed in across restarts. Changing `SESSION_SECRET` signs everyone out.

---

## ✦ Project Structure

```text
├── bot/                  # Discord bot + REST API
│   ├── src/
│   │   ├── index.js      # Entry point
│   │   ├── access.js     # Which servers a person may manage (asks Discord)
│   │   ├── env.js        # .env loading and checks
│   │   ├── client.js     # Discord client
│   │   ├── db.js         # SQLite setup (waffle.db) and upgrades
│   │   └── routes/
│   │       ├── api.js    # Express API + dashboard static files
│   │       └── auth.js   # Discord OAuth2 + session
│
├── dashboard/            # React dashboard
│   ├── public/assets/    # Pixel-art assets (waffle/...) and icon.ico
│   └── src/              # components, pages, store, api client
│
├── Dockerfile            # One image: bot + dashboard
├── docker-compose.yml    # Publishes Waffle on localhost:3003 only
├── start-waffle.bat      # Windows one-click setup and start
├── start-waffle.ps1      # Script the .bat runs
└── .env
```

---

## ✦ Version

**Current Version:** `0.1.0-beta`

---

## ✦ License

Private. All rights reserved © Takumi Labs
