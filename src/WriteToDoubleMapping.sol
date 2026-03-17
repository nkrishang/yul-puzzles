// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteToDoubleMapping {
    mapping(address user => mapping(address token => uint256 value)) public balances;

    function main(address user, address token, uint256 value) external {
        assembly {
            mstore(0x00, user)
            mstore(0x20, balances.slot)

            mstore(0x20, keccak256(0x00, 0x40))
            mstore(0x00, token)

            sstore(keccak256(0x00, 0x40), value)
        }
    }
}
