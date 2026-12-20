# Changelog
All changes made in **akademy-party** project will be listed in this file.

The format as follows the recomendations of [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). And Semantic Versioning


## [2.0.1] - 2026-12-20
### Add
- Add demo database backup
- sage-edu/database/restore.sh
- Portuguese README and restore instructions

## Update
- Add docker-compose with PostgreSQL 17


## [2.0.0] - 2026-12-17
### Add
- Add Dockerfile based on python:3.11-slim with Tryton 8.0 and SAO
- Add docker-compose with PostgreSQL 15 and Tryton services
- Add entrypoint that waits for the database, creates the admin user and activates the akademy modules
- Load credentials from .env (see .env.example)
- Include custom frontend and trytond.conf template