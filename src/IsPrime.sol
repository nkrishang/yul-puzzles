// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract IsPrime {
    function main(uint256 x) external pure returns (bool) {
        assembly {
            let notPrime := or(iszero(mod(x, 3)), or(iszero(mod(x, 2)), lt(x,2)))

            if notPrime {    
                return(0x00, 0x20)
            }

            mstore(0x00, 1)
            let ceil := div(x,2)

            for { let i := 5 } lt(i, ceil) { i := add(i, 2) } {
                if iszero(mod(x,i)) {
                    mstore(0x00, 0x00)
                    break
                }
            }

            return(0x00, 0x20)
        }
    }
}
