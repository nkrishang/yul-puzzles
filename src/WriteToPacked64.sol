// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteToPacked64 {
    uint64 public someValue1 = 7;
    uint64 public writeHere = 1;
    uint64 public someValue2 = 7;
    uint64 public someValue3 = 7;

    function main(uint256 v) external {
        assembly {

            let mask := 0xffffffffffffffff
            let cleaned := and(v, mask)

            let slotValue := sload(someValue1.slot)
            let newValue := or(and(slotValue, not(shl(64, mask))), shl(64, cleaned))

            sstore(someValue1.slot, newValue)
        }
    }
}
