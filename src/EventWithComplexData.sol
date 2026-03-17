// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract EventWithComplexData {
    // EMIT ME!!!
    event MyEvent(address indexed emitter, address[] players, uint256[] scores);

    function main(address emitter, address[] memory players, uint256[] memory scores) external {
        assembly {
            let topic := 0x06af3d8f9866c9f54dcf425d9da9f75849af90454a25bca9df5fb24d80683e6a

            // ABI Encoding of arrays (setting fmp=0):
            //
            //  Pos (add to FMP)                                Data
            //
            //      0x00            0x0000000000000000000000000000000000000000000000000000000000000040 <-- offset: relative pos of players array
            //      0x20            0x00000000000000000000000000000000000000000000000000000000000000?0 <-- offset: relative pos of scores array
            //      0x40            0x0000000000000000000000000000000000000000000000000000000000000001 <-- players array length
            //      0x60            0x0000000000000000000000000000000000000000000000000000000000000002 <-- players array elem-1
            //      0x80            0x0000000000000000000000000000000000000000000000000000000000000003 <-- players array elem-2
            //
            //      ...                                                                                         ...
            //
            //      0x?0            0x00000000000000000000000000000000000000000000000000000000000000?0 <-- scores array length
            //      0x20            0x00000000000000000000000000000000000000000000000000000000000000?0 <-- scores array elem-1
            //      0x20            0x00000000000000000000000000000000000000000000000000000000000000?0 <-- scores array elem-2
            //      ...                                                                                         ...

            let fmp := mload(0x40)
            let start := sub(players, 0x40)

            mstore(start, 0x40)                                          // `players` array offset
            mstore(add(start, 0x20), add(0x40, sub(scores, players)))    // `scores` array offset

            log2(start, sub(fmp, start), topic, emitter)
        }
    }
}
