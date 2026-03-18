// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract DeployNBytes {
    function main(uint256 size) external returns (address) {
        assembly {
            //              PUSH32                       RUNTIME_CODE `size`                           PUSH1  RUNTIME_CODE_START  PUSH1  MEMORY_DESTINATION  CODECOPY   PUSH32                      RUNTIME_CODE `size`                               PUSH1  MEM_START  RETURN  RUNTIME BYTECODE
            //   bytecode := 0x7f    0000000000000000000000000000000000000000000000000000000000000000    60            4a          60           00              39        7f        0000000000000000000000000000000000000000000000000000000000000000   60       00        f3      00......
            //
            //   initcode := 0x7f0000000000000000000000000000000000000000000000000000000000000000604a6000397f00000000000000000000000000000000000000000000000000000000000000006000f3

            // PUSH32   bytes32(`size`)     <-- runtime code size
            mstore(0x00, shl(mul(31, 8), 0x7f))
            mstore(0x01, size)

            // PUSH1    0x4a (74)           <-- runtime code offset (which is also, initcode length)
            // PUSH1    0x00                <-- memory address at which to copy runtime code
            // CODECOPY                     <-- copy run time code in memory
            mstore(0x21, shl(mul(27, 8), 0x604a600039))

            // PUSH32   bytes32(`size`)     <-- runtime code size
            mstore(0x26, shl(mul(31, 8), 0x7f))
            mstore(0x27, size)

            // PUSH1    0x00                <-- memory offset to return from
            // RETURN                       <-- return `size` amount of bytes from memory at 0x00
            mstore(0x47, shl(mul(29, 8), 0x6000f3))

            let ret := create(0, 0x00, add(0x4a, size))

            if iszero(ret) {
                revert(0,0)
            }

            mstore(0x00, ret)
            return(0x00, 0x20)
       }
    }
}
