#include "uint.hpp"
#include "unroll.hpp"

bool wires[32]{};

bool *splitter4(u8 in) {
    // & captures wires and in for us
    auto split = [&](auto i) {
        wires[i] = (in & (1 << i));
    };    

    static_for<4>(split);

    return wires;
}


u8 combiner4(bool *ptr) {
    u8 byte{}; // zero-init

    auto combine = [&](auto i) {
        byte |= ((u8)ptr[i] << i);
    };

    static_for<4>(combine);
    return byte;
}



bool *splitter8(u8 in) {
    // & captures wires and in for us
    auto split = [&](auto i) {
        wires[i] = (in & (1 << i));
    };    

    static_for<8>(split);

    return wires;
}


u8 combiner8(bool *ptr) {
    u8 byte{}; // zero-init

    auto combine = [&](auto i) {
        byte |= ((u8)ptr[i] << i);
    };

    static_for<8>(combine);
    return byte;
}



bool *splitter16(u16 in) {
    auto split = [&](auto i) {
        wires[i] = (in & (1 << i));
    };

    static_for<16>(split);
    return wires;
}


u16 combiner16(bool *ptr) {
    u16 word{};
    auto combine = [&](auto i) {
        word |= ((u16)ptr[i] << i);
    };

    static_for<16>(combine);
    return word;
}


bool *splitter32(u32 in) {
    auto split = [&](auto i) {
        wires[i] = (in & (1 << i));
    };

    static_for<32>(split);
    return wires;
}



u32 combiner32(bool *ptr) {
    u32 dword{};
    auto combine = [&](auto i) {
        dword |= ((u32)ptr[i] << i);
    };

    static_for<32>(combine);
    return dword;
}