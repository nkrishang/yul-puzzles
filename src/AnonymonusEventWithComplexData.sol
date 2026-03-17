// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract AnonymonusEventWithComplexData {
    enum Gender {
        Male,
        Female,
        Trans
    }

    struct Person {
        string name;
        uint256 age;
        Gender gender;
    }

    // EMIT ME!!!
    event MyEvent(address indexed emitter, bytes32 indexed id, Person person);

    function main(address emitter, bytes32 id, Person memory person) external {
        assembly {
            let fmp := mload(0x40)
            let personSize := sub(fmp, 0x80)

            // When `person` struct is loaded in memory, its layout is (free-mem-pointer starts at 0x80):
            //
            // 0x80:  0x00000000000000000000000000000000000000000000000000000000000000e0 <-- "string offset": the absolute address in memory where string starts
            // 0xa0:  0x0000000000000000000000000000000000000000000000000000000000000002 <-- person.age
            // 0xc0:  0x0000000000000000000000000000000000000000000000000000000000000001 <-- person.gender
            // 0xe0:  0x000000000000000000000000000000000000000000000000000000000000000a <-- string length
            // 0x100: 0x52617265536b696c6c7300000000000000000000000000000000000000000000 <-- string data
            
            // When passing `person` struct as an abi encoded argument to an event, the "string offset"
            // must communicate the _relative_ position of the string start within the struct, since the
            // absolute memory address means nothing to the API receiving the abi encoded person struct.
            //
            // Pos in ABI Encoded data      Relative pos within struct                                  Data
            //      0x00:                                               0x0000000000000000000000000000000000000000000000000000000000000020 <-- "tuple offset": where tuple offset starts in the abi encoded data
            //      0x20:                               0x00:           0x0000000000000000000000000000000000000000000000000000000000000060 <-- "string offset": the _relative_ address within tuple/struct where string starts
            //      0x40:                               0x20:           0x0000000000000000000000000000000000000000000000000000000000000002 <-- person.age
            //      0x60:                               0x40:           0x0000000000000000000000000000000000000000000000000000000000000001 <-- person.gender
            //      0x80:                               0x60:           0x000000000000000000000000000000000000000000000000000000000000000a <-- string length
            //      0xa0:                               0x80:           0x52617265536b696c6c7300000000000000000000000000000000000000000000 <-- string data
            
            // Overwrites zero slot. (mem: 0x60 -> 0x80), but ok in this context.
            let start := sub(person, 0x20)
            
            mstore(start, 0x20)
            mstore(person, 0x60)

            log3(start, add(personSize, 0x20), 0x00, emitter, id)
        }
    }
}
