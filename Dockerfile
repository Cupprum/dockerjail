FROM fedora:latest

RUN dnf install -y \
    curl \
    unzip \
    openssh-clients \
    jq \
    && dnf clean all

# Setup history
ENV HISTFILE=/root/.bash_history/.bash_history \
    HISTSIZE=100000 \
    HISTFILESIZE=100000 \
    HISTCONTROL=ignoreboth:erasedups

# Download opencode 
RUN curl -fsSL https://opencode.ai/v2/install | bash
ENV PATH="${PATH}:/root/.opencode/bin"

# Install Claude Code
RUN curl -fsSL https://claude.ai/install.sh | bash
ENV PATH="${PATH}:/root/.local/bin"
ENV CLAUDE_CONFIG_DIR='/root/.claude'

WORKDIR /home/clanker/workspace
