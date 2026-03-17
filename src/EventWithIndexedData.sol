// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract EventWithIndexedData {
    // EMIT ME!!!
    event MyEvent(address indexed emitter, bytes32 indexed id, uint256 num);

    function main(address emitter, bytes32 id, uint256 num) external {
        assembly {
            let topic := 0x044d482819499c9d5fde1245ce63873b1259fc52fc78651ccdcdf7392637d374

            mstore(0x00, num)
            log3(0x00, 0x20, topic, emitter, id)
        }
    }
}
