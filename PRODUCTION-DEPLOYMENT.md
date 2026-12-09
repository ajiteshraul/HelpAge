# Production deployment

## Recommended: Docker with a persistent volume

Requirements: Docker Engine + Docker Compose, a domain, and a TLS reverse proxy (for example, Caddy or Nginx) terminating HTTPS.

1. Review `PRIVACY-POLICY.md`, `TERMS-OF-USE-DRAFT.md` and the release checklist with the actual legal operator. Do not publish the draft unchanged.
2. From this directory run: `docker compose up -d --build`.
3. Configure the reverse proxy to forward HTTPS requests to `127.0.0.1:8080` and preserve the `Host` header.
4. Verify `https://YOUR-DOMAIN/api/health` returns `{"ok":true,...}`.
5. Confirm `NODE_ENV=production` is set in the container (it is in `compose.yaml`). Secure cookies require HTTPS at the public origin.
6. Back up the named Docker volume `helpage-data` regularly. Test restoration before real use. Encrypt backups and restrict access.
7. Monitor uptime, disk capacity, security updates and error logs. Define an incident contact and retention schedule.

## Local run

- Node.js 22.13+ is required (uses built-in `node:sqlite`).
- Windows: run `START-HELPAGE-WINDOWS.bat`.
- macOS/Linux: run `chmod +x START-HELPAGE-MAC-LINUX.sh` once, then `./START-HELPAGE-MAC-LINUX.sh`.
- Or run `npm start`.

Local HTTP is for development/testing only. For shared access, use HTTPS and persistent storage. Do not expose the SQLite database file publicly.
