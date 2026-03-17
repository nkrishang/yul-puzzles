// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract EventWithData {
    // EMIT ME!!!
    event MyEvent(uint256 number);

    function main(uint256 _number) external {
        assembly {
            let topic := 0x6c2b4666ba8da5a95717621d879a77de725f3d816709b9cbe9f059b8f875e284

            mstore(0x00, _number)
            log1(0x00, 0x20, topic)
        }
    }
}
