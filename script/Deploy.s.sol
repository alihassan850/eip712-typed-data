// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console2} from "forge-std/Script.sol";
import "../src/Assignment.sol";
contract Deploy is Script {
    function run() external {
        vm.startBroadcast();
        TypedPayment p=new TypedPayment();
        console2.log("TypedPayment",address(p));
        vm.stopBroadcast();
    }
}
