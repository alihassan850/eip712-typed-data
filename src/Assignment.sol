// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {EIP712} from "@openzeppelin/contracts/utils/cryptography/EIP712.sol";
import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
contract TypedPayment is EIP712 {
    bytes32 public constant PAYMENT_TYPEHASH=keccak256("Payment(address recipient,uint256 amount)");
    constructor() EIP712("TypedPayment","1") {}
    function digest(address recipient,uint256 amount) public view returns(bytes32){return _hashTypedDataV4(keccak256(abi.encode(PAYMENT_TYPEHASH,recipient,amount)));}
    function verify(address signer,address recipient,uint256 amount,bytes calldata signature) external view returns(bool){(address recovered,ECDSA.RecoverError err,)=ECDSA.tryRecover(digest(recipient,amount),signature);return signer!=address(0)&&err==ECDSA.RecoverError.NoError&&recovered==signer;}
}
