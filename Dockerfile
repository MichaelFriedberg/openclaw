FROM node:22-slim

# Install dependencies for node-llama-cpp and general tools
RUN apt-get update && apt-get install -y \
    git \
    curl \
    build-essential \
    cmake \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user first
RUN useradd -m -s /bin/bash openclaw

# Set up npm to use a user-local directory for global packages
ENV NPM_CONFIG_PREFIX=/home/openclaw/.npm-global
ENV PATH="/home/openclaw/.npm-global/bin:$PATH"

# Create necessary directories with correct ownership
RUN mkdir -p /home/openclaw/.npm-global \
    && mkdir -p /home/openclaw/.openclaw \
    && chown -R openclaw:openclaw /home/openclaw

# Switch to non-root user for npm install
USER openclaw
WORKDIR /home/openclaw

# Install openclaw globally (as non-root user, to user-local npm dir)
RUN npm install -g openclaw@latest

# Default command
ENTRYPOINT ["openclaw"]
CMD ["--help"]
