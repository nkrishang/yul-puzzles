// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract CreateSimpleCalldata {
    function main(bytes calldata deploymentBytecode) external returns (address) {
        assembly {
            let len := calldataload(0x24)
            
            let fmp := mload(0x40)
            calldatacopy(fmp, 0x44, len)

            let ret := create(0, fmp, len)
            
            if iszero(ret) {
                revert(0,0)
            }

            mstore(0x00, ret)
            return(0x00, 0x20)
       }
    }
}