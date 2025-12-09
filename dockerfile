FROM rust:1.91.1 AS builder

# Install dependencies
RUN apt-get update && apt-get install -y \
    curl git pkg-config libssl-dev build-essential libudev-dev cmake inotify-tools jq

ENV PATH="/root/.cargo/bin:$PATH"

# Install Solana CLI
RUN sh -c "$(curl -sSfL https://release.anza.xyz/stable/install)"
ENV PATH="/root/.local/share/solana/install/active_release/bin:$PATH"

# Install Anchor AVM
RUN cargo install --git https://github.com/solana-foundation/anchor avm --force

RUN avm install latest
# Set working directory
WORKDIR /workspace

CMD ["tail", "-f", "/dev/null"]
