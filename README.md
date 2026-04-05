<p align="center">
  <img src="logo.svg" alt="Miniboard logo" width="80">
</p>

<h1 align="center">miniboard</h1>

<p align="center">A personal task board in a single HTML file. No framework, no server, no account.</p>

## Why

I used to manage my tasks in a plain text file. It worked, but I wanted the visual clarity of a Trello-like board without the complexity, the bloat, and the mandatory sign-up. Existing tools are either too heavy, too opinionated, or require an internet connection to move a card from one column to another.

I needed something:
- **Simple** — one file, open it in a browser, done
- **Efficient** — drag & drop, keyboard shortcuts, instant search
- **Offline** — data stays in your browser (localStorage), no sync, no cloud
- **Adaptable** — it's just HTML/CSS/JS, easy to tweak to fit your workflow

## Features

- 7-column workflow: Ideas → Explore → Build → Todo P1/P2 → In Progress → Done
- Structured card templates per column
- Drag & drop between and within columns
- Search filter across all cards
- JSON export (timestamped file download) and import
- Dark theme
- Zero dependencies

## Usage

Open `miniboard.html` in your browser. That's it.

## Backup

Click **Export** to download a `miniboard-YYYY-MM-DD.json` file. Click **Import** to restore from a JSON backup.

## Docker

```bash
docker build -t miniboard .
docker run -p 8080:80 miniboard
```

Access at [http://localhost:8080](http://localhost:8080).

## Infrastructure

This project uses Terraform to manage the GitHub repository.

See `github-terraform/` for configuration.

## License

MIT
