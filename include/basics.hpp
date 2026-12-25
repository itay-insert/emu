#pragma once

#include "uint.hpp"
#include <stdbool.h>



// 1-bit gates
extern bool not_gate(bool input);
extern bool and_gate(bool a, bool b);
extern bool or_gate(bool a, bool b);
extern bool xor_gate(bool a, bool b);
extern bool nand_gate(bool a, bool b);
extern bool nor_gate(bool a, bool b);
extern bool xnor_gate(bool a, bool b);


// 8-bit gates
extern u8 not_gate8(u8 in);
extern u8 and_gate8(u8 a, u8 b);
extern u8 or_gate8(u8 a, u8 b);
extern u8 xor_gate8(u8 a, u8 b);
extern u8 nand_gate8(u8 a, u8 b);
extern u8 nor_gate8(u8 a, u8 b);
extern u8 xnor_gate8(u8 a, u8 b);


// 16-bit gates
extern u16 not_gate16(u16 in);
extern u16 and_gate16(u16 a, u16 b);
extern u16 or_gate16(u16 a, u16 b);
extern u16 xor_gate16(u16 a, u16 b);
extern u16 nand_gate16(u16 a, u16 b);
extern u16 nor_gate16(u16 a, u16 b);
extern u16 xnor_gate16(u16 a, u16 b);

