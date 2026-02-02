# OpenClaw Docker

Run OpenClaw in a Docker container. This avoids Node.js architecture issues (e.g., Apple Silicon Macs running x64 Node under Rosetta).

## Prerequisites

- Docker Desktop installed and running

## Build

```bash
docker build -t openclaw .
```

To rebuild from scratch (no cache):

```bash
docker build -t openclaw --no-cache .
```

## Usage

**Run interactively:**
```bash
docker run -it --rm openclaw
```

**Run onboarding:**
```bash
docker run -it --rm openclaw onboard
```

**Check version:**
```bash
docker run --rm openclaw --version
```

**Mount your projects directory:**
```bash
docker run -it --rm -v ~/Projects:/home/openclaw/projects openclaw
```

**Persist config between runs:**
```bash
docker run -it --rm \
  -v openclaw-config:/home/openclaw/.openclaw \
  -v ~/Projects:/home/openclaw/projects \
  openclaw
```

## Using Docker Compose

```bash
# Run openclaw
docker-compose run --rm openclaw

# Run a specific command
docker-compose run --rm openclaw onboard

# Run with shell access
docker-compose run --rm --entrypoint /bin/bash openclaw
```

Edit `docker-compose.yml` to adjust the mounted projects path.

## Troubleshooting

**Permission errors with npm/plugins:**
Rebuild the image with `--no-cache` to ensure proper directory ownership.

**Docker daemon not running:**
Start Docker Desktop from your Applications folder or run `open -a Docker`.
