// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract BalanceOf {
    // emit these
    function main(address token) external view returns (uint256) {
        assembly {
            // "balanceOf(address)"
            let selector := 0x70a08231

            mstore(0x00, shl(224, selector))
            mstore(0x04, address())

            if iszero(staticcall(gas(), token, 0x00, 0x24, 0x00, 0x20)) {
                revert(0,0)
            }

            return(0x00, 0x20)
       }
    }
}

