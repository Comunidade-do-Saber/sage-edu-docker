# Changelog
All changes made in **akademy-party** project will be listed in this file.

The format as follows the recomendations of [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). And Semantic Versioning
gunicorn


## [2.0.2] - 2026-12-21
### Added
- Gunicorn (`gthread` workers) as production WSGI server, replacing the Werkzeug development server
- Non-root `tryton` user in the Docker image
- Healthcheck for the Tryton service
- Optional Nginx reverse proxy (`proxy` profile) with `sage-edu/nginx.conf`
- Optional Cloudflare Tunnel service (`tunnel` profile) with `config.yml.example`

### Changed
- Tryton port is now published only on `127.0.0.1:8000`
- Generated `trytond.conf` is written to `/tmp` to run without root privileges

### Security
- Tunnel credentials (`sage-edu/cloudflared/*.json`) are excluded from Git and from the Docker build context


## [2.0.1] - 2026-12-20
### Added
- Demo database backup and automatic restore on first start (`sage-edu/database/restore.sh`)
- Portuguese README (`README.pt.md`) and restore instructions

### Changed
- PostgreSQL 15 → 17 (required by the backup format)
- Restore ignores object owners and privileges (`OWNER TO`, `GRANT`, `REVOKE`)

### Fixed
- Admin password is now applied at startup (`--password` with `TRYTONPASSFILE`)


## [2.0.0] - 2026-12-17
### Add
- Dockerfile based on `python:3.11-slim` with Tryton 8.0 and SAO
- Docker Compose with PostgreSQL and Tryton services
- Entrypoint that waits for the database, creates the admin user and activates the `akademy-*` modules
- Credentials loaded from `.env` (see `.env.example`)
- Custom frontend and `trytond.conf` template
- One-time import of countries and currencies