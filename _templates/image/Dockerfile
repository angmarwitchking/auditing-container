# syntax=docker/dockerfile:1.4
# Shared audit image. One Dockerfile, language layers switched on with build args.
# Built by ../bin/build-images — tags look like audit-solidity, audit-cairo-solidity, ...
FROM mcr.microsoft.com/devcontainers/base:ubuntu-22.04

# ---- base: everything every target needs ------------------------------------
ARG NODE_MAJOR=20
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      build-essential pkg-config libssl-dev clang \
      python3 python3-pip python3-venv pipx \
      jq unzip ripgrep \
 && curl -fsSL https://deb.nodesource.com/setup_${NODE_MAJOR}.x | bash - \
 && apt-get install -y --no-install-recommends nodejs \
 && corepack enable \
 && rm -rf /var/lib/apt/lists/*

USER vscode
ENV PATH=/home/vscode/.local/bin:/home/vscode/.foundry/bin:/home/vscode/.cargo/bin:${PATH}

# ---- Solidity: Foundry + Wake + Slither -------------------------------------
ARG WITH_SOLIDITY=0
RUN if [ "$WITH_SOLIDITY" = 1 ]; then \
      curl -L https://foundry.paradigm.xyz | bash \
   && foundryup \
   && pipx install eth-wake \
   && pipx install slither-analyzer \
   && pipx install solc-select ; \
    fi

# ---- Rust: rustup/cargo (NEAR, Solana/Anchor, Hyperbridge-style) ------------
ARG WITH_RUST=0
RUN if [ "$WITH_RUST" = 1 ]; then \
      curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
        | sh -s -- -y --profile default --no-modify-path ; \
    fi

# ---- Cairo: Scarb + Starknet Foundry (snforge/sncast) -----------------------
ARG WITH_CAIRO=0
RUN if [ "$WITH_CAIRO" = 1 ]; then \
      curl --proto '=https' --tlsv1.2 -sSf https://docs.swmansion.com/scarb/install.sh | sh \
   && curl -L https://raw.githubusercontent.com/foundry-rs/starknet-foundry/master/scripts/install.sh | sh \
   && snfoundryup ; \
    fi

# ---- Move: Aptos CLI ---------------------------------------------------------
ARG WITH_MOVE=0
RUN if [ "$WITH_MOVE" = 1 ]; then \
      curl -fsSL https://aptos.dev/scripts/install_cli.sh | sh ; \
    fi

# ---- your own helpers (audit-setup.sh, fix-wake.sh, ...) ---------------------
# Drop scripts into image/bin/ and rebuild; they land on PATH.
COPY --chmod=755 bin/ /usr/local/bin/
