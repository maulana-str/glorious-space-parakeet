# Contracts

This folder contains example contract(s) for the DEFI GOLDX project.

## GoldxToken.sol

- Illustrative ERC-20 implementation of the $GOLDX token.
- MAX_SUPPLY = 20,000,000 (with 18 decimals).
- The contract mints the entire MAX_SUPPLY to the deployer in the constructor.
- Includes a one-time `lockToLiquidityPool(address lpAddress)` function callable by the owner
  that transfers 70% of the MAX_SUPPLY to the provided LP address and marks the supply as locked.

Important: this is a developer-facing sample for onboarding and demonstration only. Do not use
this contract in production without a full security audit, formal verification and proper deployment scripts.
