#!/bin/bash

echo "Building AI Agent Development Environment..."
echo ""
echo "This container includes:"
echo "  - Node.js 20 (React, Next.js, Express, etc.)"
echo "  - Python 3.11+ (FastAPI, Django, Flask, etc.)"
echo "  - PostgreSQL 15 with pgvector"
echo "  - Claude AI coding assistant"
echo "  - Common development tools"
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "Error: Docker is not installed. Please install Docker first."
    exit 1
fi

# Build the Docker image
docker build -t ai-agent-dev .

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Build successful!"
    echo ""
    echo "Next steps:"
    echo "1. Run: ./run-container.sh"
    echo "2. Inside container: claude auth login (first time only)"
    echo "3. Create alias: alias c='claude --dangerously-skip-permissions'"
    echo "4. Start Claude: c"
    echo ""
    echo "To customize database settings, edit .env file or pass environment variables."
else
    echo ""
    echo "❌ Build failed. Please check the error messages above."
    exit 1
fi
