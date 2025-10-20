FROM node:20

# Install system dependencies including sudo
RUN apt-get update && apt-get install -y \
    curl \
    postgresql-client \
    postgresql \
    postgresql-contrib \
    postgresql-server-dev-15 \
    sudo \
    python3 \
    python3-pip \
    python3-venv \
    git \
    build-essential \
    # Additional common dev tools
    vim \
    wget \
    jq \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user with sudo privileges
RUN useradd -m -s /bin/bash -G sudo devuser && \
    echo "devuser ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Verify Python installation
RUN python3 --version && pip3 --version

# Install common Python packages for web development
# Users can add project-specific packages later
RUN pip3 install --break-system-packages --no-cache-dir \
    uvicorn[standard] \
    fastapi \
    flask \
    django \
    sqlalchemy \
    psycopg2-binary \
    pymongo \
    redis \
    celery \
    pydantic \
    python-dotenv \
    alembic \
    requests \
    httpx \
    pytest \
    black \
    flake8 \
    && uvicorn --version

# Install pgvector extension for AI/ML projects
RUN git clone --branch v0.5.1 https://github.com/pgvector/pgvector.git /tmp/pgvector && \
    cd /tmp/pgvector && \
    make && \
    make install && \
    cd / && \
    rm -rf /tmp/pgvector

# Install Claude AI coding assistant for devuser
USER devuser
RUN curl -fsSL https://claude.ai/install.sh | bash
USER root

ENV PATH="/home/devuser/.local/bin:${PATH}"

# Copy templates for Claude to use
COPY templates /templates
COPY CLAUDE_INITIALIZATION_PROMPT.md /CLAUDE_INITIALIZATION_PROMPT.md
COPY CLAUDE_NEW_PROJECT_INIT.md /CLAUDE_NEW_PROJECT_INIT.md
RUN chmod +x /templates/agents/init-project.sh

# Install common npm global packages
RUN npm install -g \
    nodemon \
    pm2 \
    create-react-app \
    create-next-app \
    typescript \
    ts-node \
    @types/node \
    pnpm \
    vite \
    @upstash/context7-mcp

# Version marker for tracking rebuilds
ENV CONTAINER_VERSION="1.0-generic"

# PostgreSQL setup
RUN mkdir -p /var/run/postgresql && chown postgres:postgres /var/run/postgresql

# Create flexible startup script
RUN echo '#!/bin/bash\n\
# Claude config persistence\n\
if [ -f /home/devuser/.claude/.claude.json ] && [ ! -L /home/devuser/.claude.json ]; then\n\
  ln -sf /home/devuser/.claude/.claude.json /home/devuser/.claude.json\n\
  chown devuser:devuser /home/devuser/.claude.json\n\
  echo "Linked Claude config file for persistence"\n\
elif [ ! -f /home/devuser/.claude/.claude.json ] && [ -f /home/devuser/.claude.json ]; then\n\
  cp /home/devuser/.claude.json /home/devuser/.claude/.claude.json\n\
  ln -sf /home/devuser/.claude/.claude.json /home/devuser/.claude.json\n\
  chown devuser:devuser /home/devuser/.claude.json /home/devuser/.claude/.claude.json\n\
  echo "Backed up Claude config file for persistence"\n\
fi\n\
\n\
# Ensure Claude config directory has correct permissions\n\
chown -R devuser:devuser /home/devuser/.claude 2>/dev/null || true\n\
\n\
# PostgreSQL initialization (optional)\n\
if [ "${ENABLE_POSTGRES:-true}" = "true" ]; then\n\
  if [ ! -f /var/lib/postgresql/15/main/PG_VERSION ]; then\n\
    echo "Initializing PostgreSQL data directory..."\n\
    sudo mkdir -p /var/lib/postgresql/15/main\n\
    sudo chown -R postgres:postgres /var/lib/postgresql/15/main\n\
    sudo su - postgres -c "/usr/lib/postgresql/15/bin/initdb -D /var/lib/postgresql/15/main"\n\
  else\n\
    echo "PostgreSQL data directory already initialized."\n\
    sudo chown -R postgres:postgres /var/lib/postgresql/15/main\n\
  fi\n\
  \n\
  sudo service postgresql start\n\
  sleep 2\n\
  \n\
  # Create database and user from environment variables\n\
  DB_NAME="${DB_NAME:-myapp}"\n\
  DB_USER="${DB_USER:-appuser}"\n\
  DB_PASSWORD="${DB_PASSWORD:-devpassword}"\n\
  \n\
  sudo su - postgres -c "psql -c \\"CREATE USER $DB_USER WITH PASSWORD '\''$DB_PASSWORD'\'' SUPERUSER CREATEDB;\\""  || true\n\
  sudo su - postgres -c "psql -c \\"CREATE DATABASE $DB_NAME OWNER $DB_USER;\\""  || true\n\
  sudo su - postgres -c "psql -d $DB_NAME -c \\"CREATE EXTENSION IF NOT EXISTS vector;\\""  || true\n\
  \n\
  echo ""\n\
  echo "=========================================="\n\
  echo "PostgreSQL is ready!"\n\
  echo "  Database: $DB_NAME"\n\
  echo "  User: $DB_USER (superuser)"\n\
  echo "  Extensions: pgvector installed"\n\
  echo "=========================================="\n\
fi\n\
\n\
# Ensure working directory has correct permissions\n\
sudo chown -R devuser:devuser /app 2>/dev/null || true\n\
\n\
# Display environment info\n\
echo ""\n\
echo "Development Environment:"\n\
echo "  Node: $(node --version)"\n\
echo "  Python: $(python3 --version)"\n\
echo "  pip: $(pip3 --version | cut -d\" \" -f2)"\n\
echo "  npm: $(npm --version)"\n\
echo ""\n\
\n\
# Run custom initialization script if provided\n\
if [ -f /app/scripts/init-project.sh ]; then\n\
  echo "Running project initialization script..."\n\
  chmod +x /app/scripts/init-project.sh\n\
  sudo -u devuser /app/scripts/init-project.sh\n\
fi\n\
\n\
# Switch to devuser and start bash\n\
exec sudo -u devuser -i bash -c "cd /app && exec bash"' > /usr/local/bin/start-container.sh && \
    chmod +x /usr/local/bin/start-container.sh

WORKDIR /app
RUN chown -R devuser:devuser /app

# Default PostgreSQL environment variables (can be overridden)
ENV PGHOST=localhost
ENV PGPORT=5432
ENV DB_NAME=myapp
ENV DB_USER=appuser
ENV DB_PASSWORD=devpassword
ENV ENABLE_POSTGRES=true

# Expose common development ports
EXPOSE 3000 3001 4000 5000 5001 5432 6379 8000 8080 8888

CMD ["/usr/local/bin/start-container.sh"]
