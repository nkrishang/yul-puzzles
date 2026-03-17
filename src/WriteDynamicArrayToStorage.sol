// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteDynamicArrayToStorage {
    uint256[] public writeHere;

    function main(uint256[] calldata x) external {
        assembly {
            calldatacopy(0x00, 0x24, 0x20)
            let newLen := mload(0x00)
            let currentLen := sload(writeHere.slot)

            mstore(0x00, writeHere.slot)
            let loc := keccak256(0x00, 0x20)

            let itemsStart := 0x44

            for { let i := 0 } lt(i, newLen) { i := add(i, 1) } {
                
                let offset := add(itemsStart, mul(i, 0x20))
                
                calldatacopy(0x00, offset, 0x20)

                sstore(add(loc, i), mload(0x00))
            }

            for { let j := newLen } lt(j, currentLen) { j := add(j, 1) } {
                sstore(add(loc, j), 0x00)
            }

            sstore(writeHere.slot, newLen)
        }
    }
}
