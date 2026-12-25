#pragma once
#include "uint.hpp"

extern i64 random();

// random functions
static inline u8 random_u8(u8 min, u8 max) {
    return (u8)(min + (u64)random() % (max - min + 1));
}

static inline u16 random_u16(u16 min, u16 max) {
    return (u16)(min + (u64)random() % (max - min + 1));
}

static inline u32 random_u32(u32 min, u32 max) {
    return (u32)(min + (u64)random() % (max - min + 1));
}

static inline u64 random_u64(u64 min, u64 max) {
    return min + (u64)random() % (max - min + 1);
}

static inline i8 random_i8(i8 min, i8 max) {
    return (i8)(min + (u64)random() % (max - min + 1));
}

static inline i16 random_i16(i16 min, i16 max) {
    return (i16)(min + (u64)random() % (max - min + 1));
}

static inline i32 random_i32(i32 min, i32 max) {
    return (i32)(min + (u64)random() % (max - min + 1));
}

static inline i64 random_i64(i64 min, i64 max) {
    return min + (i64)((u64)random() % (max - min + 1));
}