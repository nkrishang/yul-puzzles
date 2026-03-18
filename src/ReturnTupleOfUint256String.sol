// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReturnTupleOfUint256String {
    function main() external pure returns (uint256, string memory) {
        assembly {
            // Hex for "RareSkills": len: 10 bytes
            let str := 0x52617265536b696c6c7300000000000000000000000000000000000000000000

            let fmp := mload(0x40)

            mstore(fmp, 420)
            mstore(add(fmp, 0x20), 0x40)
            mstore(add(fmp, 0x40), 10)
            mstore(add(fmp, 0x60), str)

            return(fmp, 0x80)
        }
    }
}
