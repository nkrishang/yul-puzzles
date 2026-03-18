// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract CreateSimplePayable {
    function main(uint256 dummy, bytes memory deploymentBytecode) external payable returns (address addr) {
        assembly {
            let len := mload(deploymentBytecode)
            
            addr := create(callvalue(), add(deploymentBytecode, 0x20), len)

            if iszero(addr) {
                revert(0,0)
            }
        }
    }
}
