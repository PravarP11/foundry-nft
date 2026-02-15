# Foundry NFT Project

Hey! This is my NFT project built while working through the [Cyfrin Foundry Solidity Course](https://updraft.cyfrin.io/). I got to learn a ton about how ERC-721 tokens work under the hood — from basic IPFS-hosted metadata all the way to fully on-chain dynamic SVGs.

The project contains two separate NFT contracts that each tackle a different approach to NFT metadata storage.

## Overview

### BasicNft
A simple ERC-721 contract that mints dog NFTs. The metadata (images, attributes, etc.) lives on IPFS, and we just store the URI on-chain when minting. Straightforward and easy to understand — a great starting point.

### MoodNft
This one is way more interesting. The entire NFT — including the SVG artwork — is stored 100% on-chain as base64-encoded data. Each token has a "mood" that can be toggled between happy 😊 and sad 😢 by the owner. Flipping the mood swaps out the SVG image in the token's metadata in real time.

## Contracts

| Contract | Description |
|---|---|
| BasicNft.sol | ERC-721 with IPFS metadata |
| MoodNft.sol | Dynamic on-chain SVG NFT |

## Requirements

- [Git](https://git-scm.com/book/en/v2/Getting-Started-Installing-Git) — run `git --version` to confirm
- [Foundry](https://getfoundry.sh/) — run `forge --version` to confirm

## Getting Started

```bash
git clone https://github.com/PravarP11/foundry-nft.git
cd foundry-nft
forge install
forge build
```

To spin up a local Anvil node:

```bash
make anvil
```

## Testing

All tests live in the `test/` directory. Run them with:

```bash
forge test
```

Or against a forked Sepolia network:

```bash
forge test --fork-url $SEPOLIA_RPC_URL
```

To check test coverage:

```bash
forge coverage
```

## Deploying

### Local (Anvil)

Make sure you have a local Anvil node running in another terminal, then:

```bash
make deploy       # Deploys BasicNft
make deployMood   # Deploys MoodNft
```

### Sepolia Testnet

1. Create a `.env` file based on `.env.example` and fill in your `PRIVATE_KEY`, `SEPOLIA_RPC_URL`, and `ETHERSCAN_API_KEY`.

2. Deploy with:

```bash
make deploy ARGS="--network sepolia"
make deployMood ARGS="--network sepolia"
```

> **Note:** Never use a private key that holds real funds for development. Use a dedicated test wallet.

### Interacting After Deployment

```bash
make mint           # Mint a pug on BasicNft
make mintMoodNft    # Mint a mood NFT
make flipMoodNft    # Toggle mood on token #0
```

### Base64 Encoding Helper

If you ever need to manually generate the base64 data URIs:

```bash
# Encode the SVG
echo "data:image/svg+xml;base64,$(base64 -i ./images/dynamicNft/happy.svg)"

# Encode the full JSON metadata
echo "data:application/json;base64,$(base64 -i ./images/dynamicNft/happy_image_uri.json)"
```

## Gas Estimation

```bash
forge snapshot
```

Check the `.gas-snapshot` file for results.

## Formatting

```bash
forge fmt
```

## License

MIT
