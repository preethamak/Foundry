// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract MockV3Aggregator is AggregatorV3Interface {
    uint8 public constant DECIMALS = 8;
    int256 public constant INITIAL_PRICE = 2000e8;

    function decimals() external pure override returns (uint8) {
        return DECIMALS;
    }

    function description() external pure override returns (string memory) {
        return "ETH / USD";
    }

    function version() external pure override returns (uint256) {
        return 1;
    }

    function getRoundData(
        uint80 /* _roundId */
    ) external pure override returns (uint80, int256, uint256, uint256, uint80) {
        return (1, INITIAL_PRICE, 0, 0, 0);
    }

    function latestRoundData() external pure override returns (uint80, int256, uint256, uint256, uint80) {
        return (1, INITIAL_PRICE, 0, 0, 0);
    }
}
