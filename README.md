# Dapp-Counter

**Package Deployment ID:**\
`0xe71a085814a1fc11b05082ca93f1d4e4f2ecbe202681325f01c6caabc8ba90c7`

------------------------------------------------------------------------

## Build & Deployment Instructions

### 1. Clone the repository

``` bash
git clone https://github.com/ilieoana/Dapp-Counter.git
cd Dapp-Counter
```

### 2. Locate the Move package

Ensure you're in the directory containing `Move.toml`.

### 3. Build the Move contract

For Sui:

``` bash
sui move build
```

Generic Move:

``` bash
move build
```

### 4. Publish the package (Sui example)

``` bash
sui client publish --gas-budget 100000000
```

------------------------------------------------------------------------

## Implementation Overview (Short Version)

This project provides a minimal on-chain **counter** built in Move:

- A `Counter` resource holds a single integer value.
- Users can **create**, **increment**, and **reset** their counter.
- Move's resource ownership model ensures only the owner can modify
  their counter.
- The module showcases a simple pattern for safe state updates and
  ownership-restricted actions.

------------------------------------------------------------------------
