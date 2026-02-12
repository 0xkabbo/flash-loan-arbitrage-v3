# Flash Loan Arbitrage (Uniswap V3)

This repository provides a professional-grade implementation of a Flash Loan executor. Unlike traditional lending protocols (Aave), this contract utilizes Uniswap V3's native "Flash" feature, allowing you to borrow any asset directly from a liquidity pool, provided it is returned within the same transaction.

## Workflow
1. **Initiate**: Call `initiateFlashLoan` with the target pool and amount.
2. **Execute**: The Uniswap V3 pool calls the `uniswapV3FlashCallback` on this contract.
3. **Arbitrage**: The contract performs a swap on another DEX or pool to capture price discrepancies.
4. **Repay**: The contract automatically repays the loan plus the 0.01% - 0.3% fee.



## Optimization
- **Transient Storage**: Designed with EIP-1153 concepts for gas efficiency.
- **Low-Level Calls**: Uses direct pool interactions to bypass unnecessary router overhead.

## Requirements
- Access to an Ethereum RPC (Mainnet or L2).
- Pre-funded contract (only enough to cover the flash loan fee).
