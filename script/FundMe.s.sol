
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/Fundme.sol";
import {MockV3Aggregator} from "../lib/chainlink-brownie-contracts/contracts/src/v0.8/tests/MockV3Aggregator.sol";

contract DeployFundMe is Script {
    function run() external returns (FundMe) {
        vm.startBroadcast();

        MockV3Aggregator priceFeed = new MockV3Aggregator(
            8,
            2000e8
        );

        FundMe fundMe = new FundMe(address(priceFeed));

        vm.stopBroadcast();

        return fundMe;
    }
}
