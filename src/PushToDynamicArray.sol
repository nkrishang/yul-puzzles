// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract PushToDynamicArray {
    uint256[] pushToMe = [23, 4, 19, 3, 44, 88];

    function main(uint256 newValue) external {
        assembly {
            
            let len := sload(pushToMe.slot)

            mstore(0x00, pushToMe.slot)
            let loc := keccak256(0x00, 0x20)

            sstore(add(loc, len), newValue)
            sstore(pushToMe.slot, add(len, 1))
        }
    }

    function getter() external view returns (uint256[] memory) {
        return pushToMe;
    }
}
