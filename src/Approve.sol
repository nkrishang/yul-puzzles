// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract Approve {
    // emit these
    function main(address token, uint256 amount) external {
        assembly {
            // "approve(address,uint256)"
            let selector := 0x095ea7b3
            
            mstore(0x00, shl(224, selector))
            mstore(0x04, token)
            mstore(0x24, amount)

            if iszero(call(gas(), token, 0, 0x00, 0x44, 0, 0)) {
                revert(0,0)
            }
       }
    }
}

