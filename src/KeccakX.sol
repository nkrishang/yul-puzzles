// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract KeccakX {
    function main(uint256 x) external pure returns (bytes32) {
        assembly {
            mstore(0x00, x)
            mstore(0x40, keccak256(0x00, 0x20))
            return(0x40, 0x20)
        }
    }
}
