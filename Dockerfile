FROM fedora:latest

RUN dnf install -y \
    curl \
    unzip \
    openssh-clients \
    jq \
    && dnf clean all

# Download opencode 
RUN curl -fsSL https://opencode.ai/v2/install | bash
ENV PATH="${PATH}:/root/.opencode/bin"

# Install Claude Code
RUN curl -fsSL https://claude.ai/install.sh | bash
ENV PATH="${PATH}:/root/.local/bin"

WORKDIR /home/clanker/workspace
