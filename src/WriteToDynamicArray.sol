// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteToDynamicArray {
    uint256[] writeHere;

    function main(uint256[] memory x) external {
        assembly {
            let len := mload(x)
            sstore(writeHere.slot, len)

            mstore(0x00, writeHere.slot)
            let loc := keccak256(0x00, 0x20)
            let itemsStart := add(x, 0x20)

            for { let i := 0 } lt(i, len) { i := add(i, 1) } {
                let item := mload(add(itemsStart, mul(i, 0x20)))
                sstore(add(loc, i), item)
            }
        }
    }

    function getter() external view returns (uint256[] memory) {
        return writeHere;
    }
}
