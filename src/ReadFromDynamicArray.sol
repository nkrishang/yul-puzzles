// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReadFromDynamicArray {
    uint256[] readMe;

    function setValue(uint256[] calldata x) external {
        readMe = x;
    }

    function main(uint256 index) external view returns (uint256) {
        assembly {
            mstore(0x00, readMe.slot)
            let loc := keccak256(0x00, 0x20)

            let value := sload(add(loc, index))

            mstore(0x00, value)
            return(0x00, 0x20)
        }
    }
}
