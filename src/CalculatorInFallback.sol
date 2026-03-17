// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract CalculatorInFallback {
    uint256 public result;

    fallback() external {
        assembly {
            let selector := shr(224, calldataload(0x00))

            if lt(calldatasize(), 0x44) {
                revert(0,0)
            }
            let x := calldataload(0x04)
            let y := calldataload(0x24)

            let value := 0

            switch selector
            // add
            case 0x771602f7 {
                value := add(x,y)
            }
            // sub
            case 0xb67d77c5 {
                value := sub(x,y)
            }
            // mul
            case 0xc8a4ac9c {
                value := mul(x,y)
            }
            // div
            case 0xa391c15b {
                value := div(x,y)
            }
            default {
                revert(0,0)
            }

            sstore(result.slot, value)
        }
    }
}
