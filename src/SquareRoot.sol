// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract SquareRoot {
    function main(uint256 x) external pure returns (uint256) {
        assembly {
            function sqrt(num) -> result {
                
                let guess := div(num,2)

                for {} true {} {
                    let num_inv := div(num, guess)
                    let average := div(add(guess, num_inv), 2)
                    
                    if iszero(lt(average, guess)) {
                        break
                    }

                    guess := average
                }

                result := guess
            }

            let answer := 0

            switch x
            case 0 {
                answer := 0
            }
            case 1 {
                answer := 1
            }
            default {
                answer := sqrt(x)
            }

            mstore(0x00, answer)
            return(0x00, 0x20)
        }
    }
}