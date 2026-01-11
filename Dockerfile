# Base image
FROM node:20-bullseye

# Install Python and other tools
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    openjdk-11-jre \
    git \
    vim \
    openssh-client \
    zsh \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Create a new user (better security practice than using root)
RUN useradd -ms /bin/bash devuser

# Switch to the new user for all subsequent operations
USER devuser

# Configure npm to use user directory for global packages
# This avoids permission issues when installing global npm packages as non-root
RUN mkdir -p /home/devuser/.npm-global && \
    npm config set prefix '/home/devuser/.npm-global'

# Add npm global bin to PATH so globally installed packages are accessible
ENV PATH="/home/devuser/.npm-global/bin:$PATH"

# Install Firebase CLI as non-root user (security best practice)
RUN npm install -g firebase-tools

# Install oh-my-zsh for better shell experience
RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# Set the working directory
WORKDIR /code/app

# Default command
CMD ["tail", "-f", "/dev/null"]