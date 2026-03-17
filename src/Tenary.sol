// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract Tenary {
    uint256 public result;

    function main(uint256 a, uint256 b, uint256 c) external {
        assembly {
            let val := 30

            if gt(b,c) {
                val := 20
            }

            if gt(a,b) {
                val := 10    
            }

            sstore(result.slot, val)
        }
    }
}
