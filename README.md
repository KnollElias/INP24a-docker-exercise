# Docker Hello World (PHP, Node.js, Python)

This repo contains three minimal Dockerized web servers that render a Hello World page with the current server time and system load.

## Prerequisites
- Docker installed and running

## Structure
- `hello-world-php/`
- `hello-world-node/`
- `hello-world-python/`
- `setup.sh`

## Quick Start
Build and run one variant at a time (all map to `localhost:8080`):

```bash
./setup.sh php
./setup.sh node
./setup.sh python
```

Open `http://localhost:8080` in your browser.

## Stop and Remove Containers
If you used `setup.sh`, it already stops/removes any existing container of the same name before starting a new one.
To stop/remove manually:

```bash
docker stop hello-world-php
Docker rm hello-world-php

docker stop hello-world-node
Docker rm hello-world-node

docker stop hello-world-python
docker rm hello-world-python
```

## Build/Run Manually
PHP:
```bash
cd hello-world-php
docker build -t hello-world-php .
docker run -d --name hello-world-php -p 8080:80 hello-world-php
```

Node:
```bash
cd hello-world-node
docker build -t hello-world-node .
docker run -d --name hello-world-node -p 8080:8080 hello-world-node
```

Python:
```bash
cd hello-world-python
docker build -t hello-world-python .
docker run -d --name hello-world-python -p 8080:8080 hello-world-python
```
