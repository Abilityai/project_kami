#!/bin/bash

# Project Template Initialization Script
# This script copies templates for Claude to use when analyzing the project

echo "Project Template Setup"
echo "====================="
echo ""

# Check if we're in an empty directory or existing project
if [ -z "$(ls -A /app 2>/dev/null)" ]; then
    echo "Empty directory detected - setting up for new project"
    MODE="new"
else
    echo "Existing project detected - preparing templates"
    MODE="existing"
fi

# Function to create project structure
create_project_structure() {
    echo "Creating project memory structure..."
    
    # Create memory directories
    mkdir -p /app/memory/feature-flows
    mkdir -p /app/scripts
    mkdir -p /app/migrations
    
    # Copy templates to memory directory
    if [ -d /templates/memory ]; then
        cp /templates/memory/*.template /app/memory/
        
        # Rename templates to actual files
        for template in /app/memory/*.template; do
            if [ -f "$template" ]; then
                newname="${template%.template}"
                mv "$template" "$newname"
            fi
        done
    fi
    
    # Copy claude.md template
    if [ -f /templates/claude.md.template ]; then
        cp /templates/claude.md.template /app/claude.md
    fi
    
    # Copy .claude directory with agents and commands
    if [ -d /templates/.claude ]; then
        echo "Copying Claude configuration and agents..."
        cp -r /templates/.claude /app/
        echo "✓ Claude configuration copied"
    fi
    
    echo "✓ Project structure created"
}

# Function to initialize git repository
init_git_repo() {
    if [ ! -d /app/.git ]; then
        echo "Initializing git repository..."
        cd /app
        git init
        
        # Create .gitignore
        cat > /app/.gitignore << 'EOF'
# Dependencies
node_modules/
venv/
__pycache__/
*.pyc
.pytest_cache/

# Environment
.env
.env.local
*.local

# Logs
*.log
logs/
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Build outputs
dist/
build/
*.egg-info/
.next/
out/

# IDE
.vscode/
.idea/
*.swp
*.swo
.DS_Store

# Database
*.db
*.sqlite
postgres-data/

# Claude config (persisted separately)
claude-config/

# Temporary files
tmp/
temp/
.cache/
EOF
        
        git add .gitignore
        git commit -m "Initial commit: Add .gitignore"
        echo "✓ Git repository initialized"
    fi
}

# Function to create initial .env file
create_env_file() {
    if [ ! -f /app/.env ]; then
        echo "Creating .env template..."
        cat > /app/.env << 'EOF'
# Database Configuration
DB_HOST=localhost
DB_PORT=5432
DB_NAME=${DB_NAME:-myapp}
DB_USER=${DB_USER:-appuser}
DB_PASSWORD=${DB_PASSWORD:-devpassword}

# Application Configuration
NODE_ENV=development
PORT=5000
FRONTEND_PORT=3000

# External Services (add your API keys here)
# OPENAI_API_KEY=
# AUTH0_DOMAIN=
# AUTH0_CLIENT_ID=
# AUTH0_CLIENT_SECRET=

# Feature Flags
ENABLE_POSTGRES=true
EOF
        echo "✓ .env file created"
    fi
}

# Function to display next steps for new projects
show_new_project_steps() {
    echo ""
    echo "✅ Template setup complete!"
    echo ""
    echo "Next steps for NEW PROJECT:"
    echo ""
    echo "1. Start Claude: claude (or use alias: c)"
    echo ""
    echo "2. DEFINE REQUIREMENTS FIRST (this is critical!):"
    echo "   Choose one approach:"
    echo "   - \"Let's define requirements for my [project idea]\""
    echo "   - \"Here's my design doc: [paste existing docs]\""
    echo "   - \"Quick start: I need a [type] app that [does X]\""
    echo ""
    echo "3. After requirements.md is complete, run:"
    echo "   /init-project-memory"
    echo ""
    echo "4. This will generate:"
    echo "   - Architecture design based on YOUR requirements"
    echo "   - Prioritized roadmap for implementation"
    echo "   - All documentation customized for your project"
    echo ""
    echo "5. Then start building from the roadmap!"
    echo ""
    echo "See /CLAUDE_NEW_PROJECT_INIT.md for detailed instructions"
    echo ""
}

# Function to display next steps for existing projects
show_existing_project_steps() {
    echo ""
    echo "✅ Template setup complete!"
    echo ""
    echo "Next steps:"
    echo "1. Start Claude: claude (or use alias: c)"
    echo ""
    echo "2. Copy and paste the initialization prompt from:"
    echo "   /CLAUDE_INITIALIZATION_PROMPT.md"
    echo ""
    echo "3. Claude will analyze your project and:"
    echo "   - Update the memory/ directory with project-specific documentation"
    echo "   - Customize claude.md with your project details"
    echo "   - Build comprehensive understanding of your codebase"
    echo ""
    echo "Note: Claude configuration and agents are already set up in .claude/"
    echo ""
    echo "4. After initialization, Claude will remember your project"
    echo "   context across all future sessions"
    echo ""
}

# Main execution
case $MODE in
    "new")
        create_project_structure
        init_git_repo
        create_env_file
        show_new_project_steps
        ;;
    "existing")
        echo "Setting up templates for Claude..."
        create_project_structure
        show_existing_project_steps
        ;;
esac
