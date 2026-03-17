// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract RevertWithError {
    function main() external pure {
        assembly {
            // The 4-byte selector of `Error(string)`
            let selector := 0x08c379a0

            // The string "RevertRevert" in hex (12 bytes)
            let data := 0x5265766572745265766572740000000000000000000000000000000000000000
            
            // [selector][offset][length][data]
            mstore(0x00, shl(224, selector))
            mstore(0x04, 0x20)
            mstore(0x24, 0x0c)
            mstore(0x44, data)
            revert(0x00, 0x64)
        }
    }
}
