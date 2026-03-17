// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteToPackedDynamicArray64 {
    uint64[] public writeHere;

    function main(uint64 v1, uint64 v2, uint64 v3, uint64 v4, uint64 v5) external {
        assembly {
            mstore(0x00, writeHere.slot)
            let loc := keccak256(0x00, 0x20)

            sstore(
                loc, 
                or(
                    shl(192, v4), 
                    or(
                        shl(128, v3), 
                        or(
                            shl(64, v2), 
                            v1
                        )
                    )
                )
            )
            sstore(add(loc, 1), v5)
            sstore(writeHere.slot, 5)
        }
    }
}
