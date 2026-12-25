#include "uint.hpp"
#include "ran.hpp"
#include "unroll.hpp"
#include "splitters.hpp"
#include <string.h>

bool save[32]{};

bool transistor(u8 emitter, u8 base) {
    if (base > emitter) {
        u8 junction = base - emitter;
        return (junction >= 128);
    } else 
        return false;
}



static inline u8 bit_to_pwr(bool in) {
    return (in ? 255 : 0);
}

static inline u8 regulate_down(u8 vol) {
    if (vol >= 40)
        return (vol - 40);
    else if (vol >= 20)
        return (vol - 20);
    else
        return vol;
}


static inline u8 regulate_up(u8 vol) {
    if (((u16)vol + 40) <= 255)
        return (vol + 40);
    else if (((u16)vol + 20) <= 255)
        return (vol + 20);
    else
        return vol;
}



bool inverter(bool input, u8 emitter) {
    return bit_to_pwr(transistor(bit_to_pwr(input), emitter));
}


bool not_gate(bool input) {
    return inverter(input, 128);
}


bool and_gate(bool a, bool b) {
    u8 base = bit_to_pwr(a);
    u8 emitter = bit_to_pwr(not_gate(b));
    bool out = transistor(emitter, base);
    return out;
}


bool nand_gate(bool a, bool b) {
    return not_gate(and_gate(a, b));
}


bool or_gate(bool a, bool b) {
    bool Nand_out = nand_gate(a, b);
    bool AllZero = and_gate(not_gate(a), not_gate(b));
    bool AllOne = and_gate(a, b);

    bool NonZero = not_gate(AllZero);

    bool conditional1 = and_gate(NonZero, Nand_out);
    bool conditional2 = and_gate(AllOne, not_gate(Nand_out));

    return and_gate(nand_gate(conditional1, conditional2), NonZero); // discard both 0 state
}



bool nor_gate(bool a, bool b) {
    return (not_gate(or_gate(a, b)));
}



bool xor_gate(bool a, bool b) {
    bool out1 = or_gate(a, b);
    return and_gate(out1, nand_gate(a, b));
}


bool xnor_gate(bool a, bool b) {
    return (not_gate(xor_gate(a, b)));
}


u8 not_gate8(u8 in) {
    bool *ptr = splitter8(in);
    for (u8 i = 0; i < 8; i++)
        ptr[i] = not_gate(ptr[i]);

    return combiner8(ptr);
}



u8 and_gate8(u8 a, u8 b) { 
    bool *ptr = splitter8(a);
    memcpy(save, ptr, 8);

    ptr = splitter8(b);
    for (u8 i = 0; i < 8; i++)
        ptr[i] = and_gate(save[i], ptr[i]);

    return combiner8(ptr);
}



u8 or_gate8(u8 a, u8 b) {
    bool *ptr = splitter8(a);
    memcpy(save, ptr, 8);

    ptr = splitter8(b);
    for (u8 i = 0; i < 8; i++)
        ptr[i] = or_gate(save[i], ptr[i]);

    return combiner8(ptr);
}



u8 xor_gate8(u8 a, u8 b) {
    bool *ptr = splitter8(a);
    memcpy(save, ptr, 8);

    for (int i = 0; i < 8; i++)
        ptr[i] = xor_gate(save[i], ptr[i]);

    return combiner8(ptr);
}



u8 nand_gate(u8 a, u8 b) {
    return not_gate8(and_gate8(a, b));
}


u8 nor_gate8(u8 a, u8 b) {
    return not_gate8(or_gate8(a, b));
}


u8 xnor_gate8(u8 a, u8 b) {
    return nor_gate8(xor_gate8(a, b));
}




u16 not_gate16(u16 in) {
    u8 low = (in & 8);
    u8 high = in >> 8;

    low = not_gate8(low);
    high = not_gate8(high);
    return (((u16)high << 8) | (u16)low);
}


u16 and_gate16(u16 a, u16 b) {
    u8 high_a = a >> 8;
    u8 low_a = a & 8;

    u8 high_b = b >> 8;
    u8 low_b = b & 8;

    high_a = and_gate8(high_a, high_b);
    low_a = and_gate8(low_a, low_b);
    return (((u16)high_a >> 8) | (u16)low_a);
}



u16 or_gate16(u16 a, u16 b) {
    u8 high_a = a >> 8;
    u8 low_a = a & 8;

    u8 high_b = b >> 8;
    u8 low_b = b & 8;

    high_a = or_gate8(high_a, high_b);
    low_a = or_gate8(low_a, low_b);
    return (((u16)high_a >> 8) | (u16)low_a);
}



u16 xor_gate16(u16 a, u16 b) {
    u8 high_a = a >> 8;
    u8 low_a = a & 8;

    u8 high_b = b >> 8;
    u8 low_b = b & 8;

    high_a = xor_gate8(high_a, high_b);
    low_a = xor_gate8(low_a, low_b);
    return (((u16)high_a >> 8) | (u16)low_a);
}


u16 nand_gate16(u16 a, u16 b) {
    return (not_gate16(and_gate16(a, b)));
}


u16 nor_gate16(u16 a, u16 b) {
    return (not_gate16(or_gate16(a, b)));
}


u16 xnor_gate16(u16 a, u16 b) {
    return (not_gate16(xor_gate16(a, b)));
}
