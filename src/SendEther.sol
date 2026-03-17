// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract SendEther {

    function main(address payable to, uint256 amount) external payable {
        assembly {
            if iszero(call(gas(), to, amount, 0x00, 0x00, 0x00, 0x00)) {
                revert(0,0)
            }
        }
    }
}