// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReadFromDynamicArrayAndRevertOnFailure {
    uint256[] readMe;

    function setValue(uint256[] calldata x) external {
        readMe = x;
    }

    function main(int256 index) external view returns (uint256) {
        assembly {
            // 4-byte selector for `Panic(uint256)`
            let panicSelector := 0x4e487b71

            let len := sload(readMe.slot)

            if iszero(lt(index, len)) {
                mstore(0x00, shl(224, panicSelector))
                mstore(0x04, 0x32)
                revert(0x00, 0x24)
            }

            mstore(0x00, readMe.slot)
            let loc := keccak256(0x00, 0x20)

            let value := sload(add(loc, index))
            mstore(0x00, value)
            return(0x00, 0x20)
        }
    }
}
