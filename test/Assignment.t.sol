// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testTypedDataAndDomain() public {
        TypedPayment p=new TypedPayment(); TypedPayment other=new TypedPayment();
        (address alice,uint256 key)=makeAddrAndKey("alice"); address recipient=makeAddr("recipient");
        (uint8 v,bytes32 r,bytes32 s)=vm.sign(key,p.digest(recipient,50)); bytes memory sig=abi.encodePacked(r,s,v);
        assertTrue(p.verify(alice,recipient,50,sig)); assertFalse(p.verify(alice,recipient,51,sig)); assertFalse(other.verify(alice,recipient,50,sig));
        vm.chainId(block.chainid+1); assertFalse(p.verify(alice,recipient,50,sig));
    }
}
