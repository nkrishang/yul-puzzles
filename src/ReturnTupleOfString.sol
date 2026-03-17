// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReturnTupleOfString {
    function main() external pure returns (string memory, string memory) {
        assembly {
            // 5 bytes
            let hello := 0x48656c6c6f000000000000000000000000000000000000000000000000000000
            // 10 bytes
            let rareskills := 0x52617265536b696c6c7300000000000000000000000000000000000000000000

            let fmp := mload(0x40)

            mstore(fmp, 0x40)
            mstore(add(fmp, 0x20), 0x80)

            mstore(add(fmp, 0x40), 5)
            mstore(add(fmp, 0x60), hello)

            mstore(add(fmp, 0x80), 10)
            mstore(add(fmp, 0xa0), rareskills)

            return(fmp, 0xc0)
        }
    }
}
