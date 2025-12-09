# Note: get usdc from faucets https://faucet.circle.com/ and usd https://spl-token-faucet.com/

### Build the Docker image

    docker build -t spl_token_transfer_image .

### Start the container

    docker-compose up -d

## Run the Frontend

    cd ./web
    npm install
    npm run dev

## Requirements

- Docker and Docker Compose
- Node.js (for Vite frontend)
- Solana CLI (optional)
