// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract LengthOfDynamicArray {
    function main(uint256[] memory x) external view returns (uint256) {
        assembly {
            calldatacopy(0x00, 0x24, 0x20)
            return(0x00, 0x20)
        }
    }
}
