// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract RevertWithPanic {
    function main() external pure {
        assembly {
            // 4-byte selector for `Panic(uint256)`
            let selector := 0x4e487b71

            mstore(0x00, shl(224, selector))
            mstore(0x04, 0x01)
            revert(0x00, 0x24)
        }
    }
}
