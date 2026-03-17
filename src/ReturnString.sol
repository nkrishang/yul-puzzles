// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReturnString {
    function main() external pure returns (string memory) {
        assembly {
            // Hex for "Hello, RareSkills" (len: 17 bytes)
            let data := 0x48656c6c6f2c2052617265536b696c6c73000000000000000000000000000000

            let fmp := mload(0x40)

            mstore(fmp, 0x20)
            mstore(add(fmp, 0x20), 17)
            mstore(add(fmp, 0x40), data)

            return(fmp, 0x60)
        }
    }
}
