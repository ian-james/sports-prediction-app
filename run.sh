#!/bin/bash
dev() {
  echo "--- Senior Dev Mode: Initializing Stack ---"

  # Kill any process on these ports to prevent the "Bind failed" error
  echo "Clearing ports 8000 and 3000..."
  sudo fuser -k 8000/tcp || true
  sudo fuser -k 3000/tcp || true

  echo "Stopping orphaned containers..."
  docker-compose down --remove-orphans

  echo "Building and starting containers..."
  docker-compose up --build
}

sync_types() {
  echo "Fetching OpenAPI schema..."
  # Wait for backend to be ready if needed, then curl
  curl -s http://localhost:8000/openapi.json > openapi.json
  cd frontend && npx openapi-ts -i ../openapi.json -o src/lib/api -c @hey-api/client-fetch
}

test_backend() {
  echo "Running Pytest suite..."
  cd backend && uv run pytest
}

# --- 2. Logic to route commands ---

case "$1" in
  dev)
    dev
    ;;
  sync)
    sync_types
    ;;
  test)
    test_backend
    ;;
  *)
    echo "Usage: ./run.sh {dev|sync|test}"
    exit 1
    ;;
esac
