# Acta

A calm, private, single-file task manager for people running more than one thing at once.

Acta lives in one HTML file that runs entirely in your browser. No account, no server, no tracking — your data never leaves your computer. Open the file and start typing (or talking).

## What it does

- **Tasks** — one calm column per company or project. Type in plain language ("For Bardo, finish the deck by Thursday") and Acta works out the company, the due date, and who it's for. Each column stays a fixed height and scrolls on its own, so a busy company never pushes the others down the page.
- **Calendar** — a week view of everything due, color-coded by company. Step through one week at a time.
- **Flows** — step-by-step sequences where each step unlocks only after you finish the one before it. Set a flow to repeat (daily, weekly, or monthly) — like a weekly gym routine — and restart it with one tap.
- **Owed** — a simple ledger of what you owe people and what they owe you.
- **Done** — everything you've finished, grouped by company.
- **Voice input** — dictate tasks instead of typing (optional; see below).

Everything saves automatically, works offline, and has no dependencies.

## Install and use

1. Click the green **Code** button near the top of this page → **Download ZIP**, then unzip it.
   *(Or just download `index.html` on its own — that single file is the whole app.)*
2. Double-click **`index.html`**. It opens in your browser. That's the entire install.
3. Bookmark it so it's one click away, and use the same browser each time — your tasks are saved per browser.

To get an app-like icon, use your browser's "Install app" / "Add to Home Screen" option.

## Voice input (optional)

Browsers only allow microphone access on a *served* page, not on a file you open directly — so voice needs Acta to run through a tiny local server. Launchers are included for each system:

- **Mac** — double-click `Start Acta (Mac).command`
- **Windows** — double-click `Start Acta (Windows).bat`
- **Linux** — run `Start Acta (Linux).sh`

Each one starts a small local server, opens Acta at `http://localhost:8123`, and the microphone works there. Keep the little terminal window open while you use the app; close it to stop.

- Requires **Python** (already on most Macs and Linux; Windows users can install it from [python.org](https://www.python.org/downloads/) and check "Add Python to PATH").
- On **Mac/Linux**, the first time you may need to allow the launcher: right-click → **Open** (Mac), or run `chmod +x "Start Acta (Mac).command"` once in Terminal.
- Voice sends audio to the browser's speech service (Google, in Chrome) to transcribe it, so it needs internet. Everything you **type** stays entirely on your machine.

Prefer typing? Ignore the launchers completely and just open `index.html`.

## Your data

Acta keeps everything in your browser's local storage, on your own computer. Nothing is uploaded anywhere. Open **Settings (the gear) → Export** to save a backup file, or **Import** to restore a backup or move your data to another browser or computer.

## Run it as a live web app (optional)

Because Acta is a static file, you can host it for free with GitHub Pages so anyone can use it from a link:

1. In this repository, go to **Settings → Pages**.
2. Under **Source**, choose **Deploy from a branch**, select **`main`** and **`/ (root)`**, then **Save**.
3. After a minute or so, your app is live at `https://YOUR-USERNAME.github.io/acta/`.

Each visitor's tasks still stay private in their own browser.

## Tech notes

One self-contained `index.html`: plain HTML, CSS, and JavaScript. No build step, no frameworks, no dependencies, fully offline. Data is stored with `localStorage`.

## License

MIT — see [LICENSE](LICENSE). Free to use, change, and share.
