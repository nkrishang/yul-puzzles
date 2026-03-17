// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract PaymentSplitter {

    function main(address[] calldata recipients) external payable {
        assembly {
            let len := calldataload(0x24)
            let payPerRecipient := div(selfbalance(), len)

            for { let i := 0 } lt(i, len) { i := add(i, 1) } {
                
                if iszero(call(gas(), calldataload(add(0x44, mul(i, 0x20))), payPerRecipient, 0x00, 0x00, 0x00, 0x00)) {
                    revert(0,0)
                }
            }
        }
    }
}