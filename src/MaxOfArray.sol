// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract MaxOfArray {
    function main(uint256[] memory arr) external pure returns (uint256) {
        assembly {

            let len := mload(arr)
            if iszero(len) {
                revert(0,0)
            }

            let max := 0
            let itemStart := add(arr, 0x20)

            for { let i := 0 } lt(i, len) { i := add(i, 1) } {

                let item := mload(add(itemStart, mul(i, 0x20)))
                if gt(item, max) {
                    max := item
                }
            }

            mstore(0x00, max)
            return(0x00, 0x20)
        }
    }
}
