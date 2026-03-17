// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteTwoDynamicArraysToStorage {
    uint256[] public writeHere1;
    uint256[] public writeHere2;

    function main(uint256[] calldata x, uint256[] calldata y) external {
        assembly {
            function write(calldataOffset, storageSlot) {
                
                let newLen := calldataload(add(0x04, calldataOffset))
                let currentLen := sload(storageSlot)

                mstore(0x00, storageSlot)
                let loc := keccak256(0x00, 0x20)

                let itemsStart := add(calldataOffset, 0x24)

                for { let i := 0 } lt(i, newLen) { i := add(i, 1) } {
                    let offset := add(itemsStart, mul(i, 0x20))
                    sstore(add(loc, i), calldataload(offset))
                }

                for { let j := newLen } lt(j, currentLen) { j := add(j, 1) } {
                    sstore(add(loc, j), 0x00)
                }

                sstore(storageSlot, newLen)
            }

            // Write array x
            let xCalldataOffset := calldataload(0x04)
            write(xCalldataOffset, writeHere1.slot)

            // Write array y
            let yCalldataOffset := calldataload(0x24)
            write(yCalldataOffset, writeHere2.slot)
        }
    }
}
