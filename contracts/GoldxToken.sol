// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title GoldxToken (GOLDX)
 * @dev Illustrative ERC20 token for DEFI GOLDX.
 * Max supply = 20,000,000 tokens (with 18 decimals).
 * Provides a one-time lock-to-LP function that transfers 70% of max supply
 * to a liquidity pool address permanently (the function can be called only once).
 *
 * IMPORTANT: This sample is for demonstration and developer onboarding only.
 * DO NOT use in production without a security audit and formal verification.
 */
contract GoldxToken is ERC20, Ownable {
    uint256 public constant MAX_SUPPLY = 20_000_000 * 10**18;
    uint8 public constant LP_LOCK_PERCENT = 70; // percent

    // Whether the one-time LP lock has been executed
    bool public lpLocked;

    event LiquidityLocked(address indexed lpAddress, uint256 amount);

    constructor() ERC20("DEFI GOLDX", "GOLDX") {
        // Mint the entire supply to the contract owner for initial distribution
        // (in a real deployment, distribution rules should be carefully designed)
        _mint(msg.sender, MAX_SUPPLY);
    }

    /**
     * Lock LP supply permanently to a liquidity pool address.
     * This function sends 70% of MAX_SUPPLY to the specified LP address.
     * Can only be called once by the owner.
     */
    function lockToLiquidityPool(address lpAddress) external onlyOwner {
        require(!lpLocked, "GoldxToken: liquidity already locked");
        require(lpAddress != address(0), "GoldxToken: zero address");

        uint256 lockAmount = (MAX_SUPPLY * LP_LOCK_PERCENT) / 100;

        // Ensure the owner has enough balance to transfer
        require(balanceOf(msg.sender) >= lockAmount, "GoldxToken: insufficient balance for lock");

        lpLocked = true; // set lock before transfer to prevent reentrancy confusion

        _transfer(msg.sender, lpAddress, lockAmount);

        emit LiquidityLocked(lpAddress, lockAmount);
    }

    // No external mint function is provided. The constructor mints the full MAX_SUPPLY
    // to the deployer. Additional minting is not exposed by this contract.
}
