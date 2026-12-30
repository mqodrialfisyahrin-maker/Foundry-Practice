// SPDX-License-Identifier MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Savings} from "../src/Savings.sol";

contract SavingsTest is Test {
    Savings savings;
    address sammy = address(0x54337);

    receive() external payable {}

    function setUp() public {
        savings = new Savings();
    }

    function test_balanceIsZero() public view {
        assertEq(savings.getBalance(sammy), 0);
    }

    function test_Saving() public {
        vm.deal(sammy, 10 ether);
        vm.prank(sammy);
        savings.save{value: 5 ether}();
        assertEq(savings.getBalance(sammy), 5 ether);
    }

    function test_SavingWithZeroValue() public {
        vm.deal(sammy, 2 ether);
        vm.prank(sammy);
        vm.expectRevert("Value cannot be zero");
        savings.save{value: 0 }();
        assertEq(savings.getBalance(sammy), 0);
    }

    function test_withdraw() public {
        vm.deal(sammy, 10 ether);
        vm.prank(sammy);
        savings.save{value: 10 ether}();

        vm.prank(sammy);
        savings.withdraw(10 ether);
        assertEq(savings.getBalance(sammy), 0 );
    }

    function test_withdrawRevertZeroAmount() public {
        vm.deal(sammy, 10 ether);
        vm.prank(sammy);
        savings.save{value: 10 ether}();

        vm.prank(sammy);
        vm.expectRevert("Amount cannot be zero");
        savings.withdraw(0 ether);
        assertEq(savings.getBalance(sammy), 10 ether);
    }

    function test_withdrawRevertInsufficietBalance() public {
        vm.deal(sammy, 10 ether);
        vm.prank(sammy);
        savings.save{value: 5 ether}();

        vm.prank(sammy);
        vm.expectRevert("Insufficient balances");
        savings.withdraw(15 ether);
        assertEq(savings.getBalance(sammy), 5 ether);
    }
}