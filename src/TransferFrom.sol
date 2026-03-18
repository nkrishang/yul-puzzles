// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract TransferFrom {
    address owner;
    address token;

    constructor(address _token) {
        owner = msg.sender;
        token = _token;
    }

    function main(uint256 amount) external {
        assembly {
            // "transferFrom(address,address,uint256)"
            let selector := 0x23b872dd

            mstore(0x00, shl(224, selector))
            mstore(0x04, caller())
            mstore(0x24, address())
            mstore(0x44, amount)

            if iszero(call(gas(), sload(token.slot), 0, 0x00, 0x64, 0,0)) {
                revert(0,0)
            }
        }
    }
}

