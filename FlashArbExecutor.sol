// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@uniswap/v3-core/contracts/interfaces/callback/IUniswapV3FlashCallback.sol";
import "@uniswap/v3-core/contracts/interfaces/IUniswapV3Pool.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract FlashArbExecutor is IUniswapV3FlashCallback {
    address public immutable owner;

    struct FlashCallbackData {
        uint256 amount0;
        uint256 amount1;
        address payer;
    }

    constructor() {
        owner = msg.sender;
    }

    function initiateFlashLoan(
        address pool,
        uint256 amount0,
        uint256 amount1
    ) external {
        // Data passed to the callback
        bytes memory data = abi.encode(FlashCallbackData({
            amount0: amount0,
            amount1: amount1,
            payer: msg.sender
        }));

        IUniswapV3Pool(pool).flash(address(this), amount0, amount1, data);
    }

    function uniswapV3FlashCallback(
        uint256 fee0,
        uint256 fee1,
        bytes calldata data
    ) external override {
        FlashCallbackData memory decoded = abi.decode(data, (FlashCallbackData));

        // SECURITY: Ensure caller is a valid Uniswap V3 Pool
        // (In production, verify the pool address via the Factory)
        
        // --- ARBITRAGE LOGIC START ---
        // Insert your custom logic here: 
        // e.g., Swap borrowed tokens on SushiSwap to make a profit.
        // --- ARBITRAGE LOGIC END ---

        // Repay the loan + fee
        if (decoded.amount0 > 0) {
            IERC20(IUniswapV3Pool(msg.sender).token0()).transfer(msg.sender, decoded.amount0 + fee0);
        }
        if (decoded.amount1 > 0) {
            IERC20(IUniswapV3Pool(msg.sender).token1()).transfer(msg.sender, decoded.amount1 + fee1);
        }
        
        // Transfer remaining profit to owner
    }
}
