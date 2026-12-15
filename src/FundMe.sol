// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract FundMe {
    address public owner;
    uint256 public minimumUsd = 5e18;
    AggregatorV3Interface public priceFeed;

    uint256 public currentRound = 1;

    struct FundingRecord {
        uint256 amount;
        uint256 round;
    }

    mapping(address => FundingRecord) private fundingRecords;

    constructor(address _priceFeed) {
        owner = msg.sender;
        priceFeed = AggregatorV3Interface(_priceFeed);
    }

    function fund() public payable {
        require(msg.value > 0, "You must send ETH");

        uint256 amountInUsd = getConversionRate(msg.value);

        require(amountInUsd >= minimumUsd, "Minimum $5 required");

        FundingRecord storage record = fundingRecords[msg.sender];

        if (record.round != currentRound) {
            record.amount = 0;
            record.round = currentRound;
        }

        record.amount += msg.value;
    }

    function addressToAmountFunded(address funder) public view returns (uint256) {
        if (fundingRecords[funder].round != currentRound) {
            return 0;
        }

        return fundingRecords[funder].amount;
    }

    function getPrice() public view returns (uint256) {
        (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound) =
            priceFeed.latestRoundData();

        require(answer > 0, "Invalid price");
        require(startedAt > 0, "Round not started");
        require(updatedAt > 0, "Round not complete");
        require(answeredInRound >= roundId, "Round not answered");
        // forge-lint: disable-next-line(block-timestamp)
        require(updatedAt <= block.timestamp, "Invalid timestamp");

        // forge-lint: disable-next-line(block-timestamp)
        require(block.timestamp - updatedAt <= 1 hours, "Stale price");

        // Safe because answer is checked to be positive above.
        // forge-lint: disable-next-line(unsafe-typecast)
        return uint256(answer) * 1e10;
    }

    function getConversionRate(uint256 ethAmount) public view returns (uint256) {
        uint256 ethPrice = getPrice();

        uint256 ethAmountInUsd = (ethPrice * ethAmount) / 1e18;

        return ethAmountInUsd;
    }

    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");

        uint256 amount = address(this).balance;

        // Start a new funding round before sending ETH.
        currentRound++;

        (bool success,) = payable(owner).call{value: amount}("");

        require(success, "Withdrawal failed");
    }
}
