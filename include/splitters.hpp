#pragma once
#include "uint.hpp"

extern bool wires[32];

// splitter functions
extern bool *splitter4(u8 in);
extern u8 combiner4(bool *ptr);

extern bool *splitter8(u8 in);
extern u8 combiner8(bool *ptr);


extern bool *splitter16(u16 in);
extern u16 combiner16(bool *ptr);


extern bool *splitter32(u32 in);
extern u32 combiner32(bool *ptr);