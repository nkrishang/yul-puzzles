// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract SendAllEther {

    function main(address payable to) external payable {
        assembly {
            if iszero(call(gas(), to, selfbalance(), 0x00, 0x00, 0x00, 0x00)) {
                revert(0,0)
            }
        }
    }
}