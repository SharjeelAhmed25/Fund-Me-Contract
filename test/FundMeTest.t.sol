// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";
import {MockV3Aggregator} from "../lib/chainlink-brownie-contracts/contracts/src/v0.8/tests/MockV3Aggregator.sol";

contract FundMeTest is Test {
    FundMe fundMe;
    MockV3Aggregator mockPriceFeed;

    address USER = makeAddr("user");
    address USER_TWO = makeAddr("userTwo");

    function setUp() public {
        mockPriceFeed = new MockV3Aggregator(8, 2000e8);

        fundMe = new FundMe(address(mockPriceFeed));

        vm.deal(USER, 10 ether);
        vm.deal(USER_TWO, 10 ether);
        vm.deal(address(this), 10 ether);
    }

    receive() external payable {}

    function testPriceFeed() public view {
        assertEq(fundMe.getPrice(), 2000e18);
    }

    function testMinimumFunding() public {
        vm.prank(USER);
        fundMe.fund{value: 0.01 ether}();

        assertEq(fundMe.addressToAmountFunded(USER), 0.01 ether);
    }

    function testRejectBelowMinimum() public {
        vm.prank(USER);
        vm.expectRevert("Minimum $5 required");
        fundMe.fund{value: 0.001 ether}();
    }

    function testRejectStalePrice() public {
        vm.warp(block.timestamp + 2 hours);

        vm.prank(USER);
        vm.expectRevert("Stale price");
        fundMe.fund{value: 0.01 ether}();
    }

    function testOnlyOwnerCanWithdraw() public {
        vm.prank(USER);
        fundMe.fund{value: 0.01 ether}();

        vm.prank(USER);
        vm.expectRevert("Only owner can withdraw");
        fundMe.withdraw();
    }

    function testOwnerCanWithdraw() public {
        vm.prank(USER);
        fundMe.fund{value: 0.01 ether}();

        fundMe.withdraw();

        assertEq(address(fundMe).balance, 0);
        assertEq(fundMe.addressToAmountFunded(USER), 0);
    }

    function testNewRoundAfterWithdrawal() public {
        vm.prank(USER);
        fundMe.fund{value: 0.01 ether}();

        fundMe.withdraw();

        assertEq(fundMe.currentRound(), 2);
        assertEq(fundMe.addressToAmountFunded(USER), 0);

        vm.prank(USER);
        fundMe.fund{value: 0.02 ether}();

        assertEq(fundMe.addressToAmountFunded(USER), 0.02 ether);
    }

    function testMultipleFunders() public {
        vm.prank(USER);
        fundMe.fund{value: 0.01 ether}();

        vm.prank(USER_TWO);
        fundMe.fund{value: 0.02 ether}();

        assertEq(fundMe.addressToAmountFunded(USER), 0.01 ether);
        assertEq(fundMe.addressToAmountFunded(USER_TWO), 0.02 ether);
    }
}
