// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract BatchEvents {
    // EMIT ME!!!
    event MyEvent(address indexed emitter, bytes32 indexed id, uint256 num);

    function main(address[] memory emitters, bytes32[] memory ids, uint256[] memory nums) external {
        assembly {
            let topic := 0x044d482819499c9d5fde1245ce63873b1259fc52fc78651ccdcdf7392637d374

            let len := mload(emitters)
            let ceil := add(len, 1)

            for { let i := 1 } lt(i, ceil) { i := add(i, 1) } {
                
                let offset :=  mul(0x20, i)

                mstore(0x00, mload(add(nums, offset)))

                log3(0x00, 0x20, topic, mload(add(emitters, offset)), mload(add(ids, offset)))
            }
        }
    }
}
