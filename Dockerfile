# Start from a slim Python image
FROM python:3.12-slim

# Set environment to include both cargo and local bin directories
ENV PATH="/root/.cargo/bin:/root/.local/bin:$PATH"

# Install required system packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    curl \
    wget \
    build-essential \
    ca-certificates \
    libssl-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Install Rust (required for compiling some dependencies)
RUN curl https://sh.rustup.rs -sSf | bash -s -- -y

# Install uv (a fast Python package/dependency manager)
RUN wget -qO- https://astral.sh/uv/install.sh | bash

# Set working directory
WORKDIR /app

# Copy project metadata and code
#COPY pyproject.toml README.md ./
#COPY roman_converter/ ./roman_converter/

COPY . .  

RUN uv pip install --editable . redis --system && uv sync

# Use bash explicitly
# SHELL ["/bin/bash", "-c"]

# Sync dependencies
#RUN uv sync

# define entrypoint for the container
# This allows the container to run the CLI app directly when started, without needing to specify the script name
ENTRYPOINT ["uv", "run", "roman"]
# CMD []

# Default command to run my CLI app
#CMD []