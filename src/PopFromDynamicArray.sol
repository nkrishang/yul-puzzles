// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract PopFromDynamicArray {
    uint256[] popFromMe = [23, 4, 19, 3, 44, 88];

    function main() external {
        assembly {
            let targetLen := sub(sload(popFromMe.slot), 1)

            mstore(0x00, popFromMe.slot)
            let loc := keccak256(0x00, 0x20)

            sstore(add(loc, targetLen), 0x00)
            sstore(popFromMe.slot, targetLen)
        }
    }

    function getter() external view returns (uint256[] memory) {
        return popFromMe;
    }

    function lastElementSlotValue(bytes32 s) external view returns (uint256 r) {
        assembly {
            r := sload(s)
        }
    }
}
