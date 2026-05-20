// ABI interface for the precompiled Counter contract in Counter.boc.

enum Errors {
    NotOwner = 100
    CounterUnderflow = 0x1001
    InvalidMessage = 0xFFFF
}

struct Storage {
    id: uint32
    owner: address
    counter: uint32
}

struct (0x7e8764ef) IncreaseCounter {
    increaseBy: uint32
}

struct (0x283b4c3f) DecreaseCounter {
    decreaseBy: uint32
}

struct (0x3a752f06) ResetCounter {}

type AllowedMessage =
    | IncreaseCounter
    | DecreaseCounter
    | ResetCounter

contract Counter {
    storage: Storage
    incomingMessages: AllowedMessage
}

get fun currentCounter(): int {
    return 0;
}

get fun owner(): address {
    return address("0:0000000000000000000000000000000000000000000000000000000000000000");
}
