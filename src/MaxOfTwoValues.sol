// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract MaxOfTwoValues {
    function main(uint256 x, uint256 y) external pure returns (uint256) {
        assembly {
            let max := y

            if gt(x,y) {
                max := x
            }

            mstore(0x00, max)
            return(0x00, 0x20)
        }
    }
}
