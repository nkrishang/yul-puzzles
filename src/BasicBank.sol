// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract BasicBank {
    // emit these
    event Deposit(address indexed depositor, uint256 amount);
    event Withdraw(address indexed withdrawer, uint256 amount);

    error InsufficientBalance();

    mapping(address => uint256) public balances;

    function deposit() external payable {
        bytes32 depositSelector = Deposit.selector;
        assembly {
            let depositor := caller()

            mstore(0x00, depositor)
            mstore(0x20, balances.slot)
            let loc := keccak256(0x00, 0x40)

            let currentValue := sload(loc)
            let incomingValue := callvalue()

            let newValue := add(currentValue, incomingValue)

            if lt(newValue, currentValue) {
                revert(0,0)
            }
            sstore(loc, newValue)

            mstore(0x00, incomingValue)
            log2(0x00, 0x20, depositSelector, depositor)
        }
    }

    function withdraw(uint256 amount) external returns (uint256 bal) {
        bytes32 withdrawSelector = Withdraw.selector;
        bytes4 insufficientBalanceSelector = InsufficientBalance.selector;
        assembly {
            let withdrawer := caller()

            mstore(0x00, withdrawer)
            mstore(0x20, balances.slot)
            let loc := keccak256(0x00, 0x40)

            let currentBalance := sload(loc)
            
            if lt(currentBalance, amount) {
                mstore(0x00, insufficientBalanceSelector)
                revert(0x00, 0x20)
            }
            sstore(loc, sub(currentBalance, amount))

            if iszero(call(gas(), withdrawer, amount, 0x00, 0x00, 0x00, 0x00)) {
                revert(0,0)
            }

            mstore(0x00, amount)
            log2(0x00, 0x20, withdrawSelector, withdrawer)
        }
    }
}

