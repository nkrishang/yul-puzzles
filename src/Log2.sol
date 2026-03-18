// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract Log2 {

    function main(uint256 x) external pure returns (uint256) {
        assembly {
            if iszero(x) {
                revert(0,0)
            }

            let result := 0

            for { let i := 0 } lt(i, 256) { i := add(i, 1) } {
                if and(shr(i, x), 1) {
                    result := i
                }
            }

            mstore(0x00, result)
            return(0x00, 0x20)
        }
    }

    function optimized(uint256 x) external pure returns (uint256) {
        assembly {
            if iszero(x) {
                revert(0, 0)
            }

            let result := 0

            if gt(x, 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF) { x := shr(128, x) result := 128 }
            if gt(x, 0xFFFFFFFFFFFFFFFF)                 { x := shr(64, x)  result := or(result, 64) }
            if gt(x, 0xFFFFFFFF)                         { x := shr(32, x)  result := or(result, 32) }
            if gt(x, 0xFFFF)                             { x := shr(16, x)  result := or(result, 16) }
            if gt(x, 0xFF)                               { x := shr(8, x)   result := or(result, 8) }
            if gt(x, 0xF)                                { x := shr(4, x)   result := or(result, 4) }
            if gt(x, 0x3)                                { x := shr(2, x)   result := or(result, 2) }
            if gt(x, 0x1)                                {                   result := or(result, 1) }

            mstore(0x00, result)
            return(0x00, 0x20)
        }
    }
}
