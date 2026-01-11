# Local DevOps Observability Lab

A local DevOps project that demonstrates containerization, CI/CD, security scanning, and observability. This repo starts with a minimal FastAPI service and grows step-by-step into a full local stack (PostgreSQL, Prometheus, Grafana), with GitHub Actions pipelines and image publishing to GHCR.

## Requirements

- Python 3.12
- `uv` (recommended) or `python -m venv`
- Docker (for later milestones)

## Quick start (local)

```bash
uv venv --python 3.12
uv sync --all-extras
make dev
```

Then check:

```bash
curl -sS localhost:8000/healthz
curl -sS localhost:8000/readyz
```

## Tests & lint

```bash
make test
make lint
```

## Project milestones (roadmap)

1. Skeleton FastAPI app + tests + lint
2. Dockerfile for the service
3. Docker Compose with Postgres
4. GitHub Actions (lint/test/build)
5. Security (Trivy + SBOM)
6. Prometheus + Grafana (metrics + dashboard)
7. Simple API-key auth for business endpoints
8. GHCR publish on tags

## Development notes

- Readiness will be wired to the database once Postgres is added.
- API key auth will be introduced after observability is in place.
