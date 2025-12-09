#!/bin/bash
set -e

# --- Paths ---
WORKSPACE_DIR="/workspace"
KEYPAIR_PATH="$WORKSPACE_DIR/id.json"
PUBKEY_FILE="$WORKSPACE_DIR/web/src/publickey.txt"
USDC_MINT="4zMMC9srt5Ri5X14GAgXhaHii3GnPAEERYPJgZJDncDU"

echo "------- Solana Devnet Setup -------"

# 1) Configure devnet
solana config set --url https://api.devnet.solana.com

# 2) Create keypair if missing
if [ ! -f "$KEYPAIR_PATH" ]; then
    echo "Keypair not found — generating new one"
    solana-keygen new --outfile "$KEYPAIR_PATH" --no-passphrase
else
    echo "Using existing keypair at $KEYPAIR_PATH"
fi

# 3) Point solana CLI to this keypair
solana config set --keypair "$KEYPAIR_PATH"

# 4) Save pubkey for frontend
PUBKEY=$(solana-keygen pubkey "$KEYPAIR_PATH")
echo "$PUBKEY" > "$PUBKEY_FILE"
echo "Public key: $PUBKEY"
echo "Saved to $PUBKEY_FILE"

# 5) Airdrop SOL if balance < 10
BALANCE=$(solana balance "$KEYPAIR_PATH")
# Airdrop 2 SOL for testing (ignore errors)
if [ "$BALANCE" -lt 10 ]; then
echo "Balance is low ($BALANCE SOL). Airdropping 2 SOL..."
solana airdrop 10 || true
fi

echo "Current SOL balance:"
solana balance

echo "------- Creating USDC ATA -------"

ATA=$(spl-token create-account "$USDC_MINT" --fee-payer "$KEYPAIR_PATH" 2>/dev/null || true)
echo "$ATA"

ATA_ADDRESS=$(spl-token accounts --output json \
  | jq -r "
      .. | objects 
      | select(has(\"mint\") and .mint == \"$USDC_MINT\") 
      | .address // empty
    "
)


echo "USDC ATA created: $ATA_ADDRESS"

echo "------- Final token balances -------"
spl-token accounts

echo "Container setup complete. Keeping alive..."
tail -f /dev/null
