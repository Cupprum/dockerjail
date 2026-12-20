FROM fedora:latest

# Setup history
ENV HISTFILE=/root/.bash_history/.bash_history \
    HISTSIZE=100000 \
    HISTFILESIZE=100000 \
    HISTCONTROL=ignoreboth:erasedups

# Install tools
RUN dnf update -y && dnf install -y \
    curl \
    jq \
    unzip \
    which \
    openssh-clients \
    golang \
    uv \
    && dnf clean all

# Download opencode
RUN curl -fsSL https://opencode.ai/v2/install | bash
ENV PATH="${PATH}:/root/.opencode/bin"

# Install Claude Code
RUN curl -fsSL https://claude.ai/install.sh | bash
ENV PATH="${PATH}:/root/.local/bin"
ENV CLAUDE_CONFIG_DIR='/root/.claude'

# Install Python 3.15
RUN uv python install --default 3.15

WORKDIR /home/clanker/workspace
