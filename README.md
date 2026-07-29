# nhpark-db

Canonical containerized PostgreSQL for the nhpark microservices (development).

Prerequisites
- Docker (Compose v2)
- Optional: `psql` client for troubleshooting

Quick start (from this folder)

```bash
# build and start the canonical dev stack (db + services + ui)
docker compose up -d --build

# inspect logs
docker compose logs --tail 200 nhpark-ui

# run schema or sample-data SQL inside the running DB container
docker compose exec -T db psql -U nhpark -d nhpark -f /docker-entrypoint-initdb.d/00-init.sql
docker compose exec -T db psql -U nhpark -d nhpark -f /docker-entrypoint-initdb.d/01-sample-data.sql

# stop containers
docker compose down -v

```

Important notes
- SQL files in `data/` are mounted to `/docker-entrypoint-initdb.d` and are executed only when the Postgres data directory is empty (first initialization).
- The stack uses a named volume `nhpark_db_data` to persist data across restarts; remove it with `docker compose down -v` when you need a fresh DB.
- The Compose file creates a bridge network `nhpark-net`; per-service compose files can reference this network as `external: true` if you prefer running them standalone — create the network first with:

Layout
- `docker-compose.yml` — canonical dev stack
- `data/` — SQL init scripts (`00-init.sql`, `01-sample-data.sql`)

If you'd like, I can also:
- update per-service compose files to reference the root network as `external: true`.

Service URLs (for testing)

- UI: http://localhost:8088/
- Customer service: http://localhost:8081/customer
- Address service: http://localhost:8082/address
- Location service: http://localhost:8083/location
- Booking service: http://localhost:8084/booking
- Vehicle service: http://localhost:8085/vehicle
- Postgres (psql): postgres://nhpark:p@ssw0rd@localhost:5432/nhpark
