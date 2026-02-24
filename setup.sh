#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: ./setup.sh [php|node|python]

Builds and runs the selected Hello World container on localhost:8080.
If a container with the same name already exists, it will be stopped and removed.
USAGE
}

if [[ ${1:-} == "-h" || ${1:-} == "--help" || ${1:-} == "" ]]; then
  usage
  exit 0
fi

lang="$1"

case "$lang" in
  php)
    name="hello-world-php"
    dir="hello-world-php"
    port_map="8080:80"
    ;;
  node)
    name="hello-world-node"
    dir="hello-world-node"
    port_map="8080:8080"
    ;;
  python)
    name="hello-world-python"
    dir="hello-world-python"
    port_map="8080:8080"
    ;;
  *)
    echo "Unknown target: $lang" >&2
    usage
    exit 1
    ;;
esac

if docker ps -a --format '{{.Names}}' | grep -q "^${name}$"; then
  echo "Stopping existing container: ${name}"
  docker stop "${name}" >/dev/null || true
  echo "Removing existing container: ${name}"
  docker rm "${name}" >/dev/null || true
fi

echo "Building image: ${name}"
docker build -t "${name}" "${dir}"

echo "Running container: ${name} on http://localhost:8080"
docker run -d --name "${name}" -p "${port_map}" "${name}"
