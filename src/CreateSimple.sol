// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract CreateSimple {
    function main(bytes memory deploymentBytecode) external returns (address) {
        assembly {
            let len := mload(deploymentBytecode)            
            let ret := create(0, add(deploymentBytecode, 0x20), len)
            
            if iszero(ret) {
                revert(0,0)
            }

            mstore(0x00, ret)
            return(0x00, 0x20)
        }
    }
}
