// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract FizzBuzz {
    function main(uint256 num) external pure returns (string memory) {
        assembly {
            // Hex for "fizz" (len: 4 bytes)
            let fizz := 0x66697a7a00000000000000000000000000000000000000000000000000000000
            // Hex for "buzz" (len: 4 bytes)
            let buzz := 0x62757a7a00000000000000000000000000000000000000000000000000000000
            // Hex for "fizzbuzz" (len: 8 bytes)
            let fizzbuzz := 0x66697a7a62757a7a000000000000000000000000000000000000000000000000

            let fmp := mload(0x40)

            if iszero(mod(num, 15)) {
                mstore(fmp, 0x20)
                mstore(add(fmp, 0x20), 8)
                mstore(add(fmp, 0x40), fizzbuzz)
                return(fmp, 0x48)
            }

            if iszero(mod(num, 3)) {
                mstore(fmp, 0x20)
                mstore(add(fmp, 0x20), 4)
                mstore(add(fmp, 0x40), fizz)
                return(fmp, 0x44)
            }

            if iszero(mod(num, 5)) {
                mstore(fmp, 0x20)
                mstore(add(fmp, 0x20), 4)
                mstore(add(fmp, 0x40), buzz)
                return(fmp, 0x44)
            }
        }
    }
}
