// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract KeccakSecondCalldata {
    function main(uint256, uint256, uint256) external pure returns (bytes32) {
        assembly {
            calldatacopy(0x00, 0x24, 0x20)
            mstore(0x20, keccak256(0x00, 0x20))
            return(0x20, 0x20)
        }
    }
}
