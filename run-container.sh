#!/bin/bash

# Load environment variables if .env file exists
if [ -f .env ]; then
    echo "Loading environment variables from .env file..."
    export $(cat .env | grep -v '^#' | xargs)
fi

# Set default values if not provided
PROJECT_NAME="${PROJECT_NAME:-ai-agent-project}"
DB_NAME="${DB_NAME:-myapp}"
DB_USER="${DB_USER:-appuser}"
DB_PASSWORD="${DB_PASSWORD:-devpassword}"
ENABLE_POSTGRES="${ENABLE_POSTGRES:-true}"

echo "Starting AI Agent Development Container..."
echo ""
echo "Project: $PROJECT_NAME"
if [ "$ENABLE_POSTGRES" = "true" ]; then
    echo "PostgreSQL will be initialized with:"
    echo "  - Database: $DB_NAME"
    echo "  - User: $DB_USER"
    echo "  - Password: [hidden]"
fi
echo ""
echo "Container features:"
echo "  - Working directory synced to ./working-directory"
echo "  - PostgreSQL data persisted to ./postgres-data"
echo "  - Claude config persisted to ./claude-config"
echo "  - Running as 'devuser' with sudo privileges (not root)"
echo ""
echo "Quick start commands:"
echo "  1. claude auth login    (first time only)"
echo "  2. alias c='claude --dangerously-skip-permissions'"
echo "  3. c    (start Claude)"
echo "  4. Paste the prompt from /CLAUDE_INITIALIZATION_PROMPT.md"
echo ""
echo "Ports exposed:"
echo "  - 3000-3001: Frontend dev servers"
echo "  - 5000-5001: Backend API servers"
echo "  - 5432: PostgreSQL"
echo "  - 8000, 8080: Alternative web servers"
echo ""
echo "To exit: type 'exit'"
echo ""
echo "=========================================="
echo ""

# Create directories if they don't exist
mkdir -p working-directory postgres-data claude-config

# Run the container with all necessary mounts and environment variables
docker run -it \
  --name "$PROJECT_NAME-dev" \
  --rm \
  -v $(pwd)/working-directory:/app \
  -v $(pwd)/postgres-data:/var/lib/postgresql/15/main \
  -v $(pwd)/claude-config:/home/devuser/.claude \
  -w /app \
  -p 3000:3000 \
  -p 3001:3001 \
  -p 4000:4000 \
  -p ${BACKEND_PORT}:5000 \
  -p 5001:5001 \
  -p 5432:5432 \
  -p 8000:8000 \
  -p 8080:8080 \
  -e DB_NAME="$DB_NAME" \
  -e DB_USER="$DB_USER" \
  -e DB_PASSWORD="$DB_PASSWORD" \
  -e ENABLE_POSTGRES="$ENABLE_POSTGRES" \
  -e PGDATABASE="$DB_NAME" \
  -e PGUSER="$DB_USER" \
  -e PGPASSWORD="$DB_PASSWORD" \
  ai-agent-dev
