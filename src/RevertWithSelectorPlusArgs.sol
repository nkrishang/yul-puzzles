// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract RevertWithSelectorPlusArgs {
    error RevertData(uint256); // selector: 0xae412287

    function main(uint256 x) external pure {
        assembly {
            mstore(0x00, shl(224, 0xae412287))
            mstore(0x04, x)
            revert(0x00, 0x24)
        }
    }
}
