// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract SimpleCallWithValue {

    function main(address t) external payable {
        assembly {
            let selector := 0xc2985578
            mstore(0x00, shl(224, selector))

            if iszero(call(gas(), t, callvalue(), 0x00, 0x04, 0, 0)) {
                revert(0,0)
            }
       }
    }
}