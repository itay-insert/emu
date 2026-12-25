#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include "components.hpp"
#include "uint.hpp"
#include "tests.hpp"


i64 random() {
    u32 high = (u32)rand();
    u32 low = (u32)rand();
    i64 seed = ((i64)high << 32) | (i64)low;
    return seed;
}




int main() {
    srand((unsigned)time(NULL));   // seed once
    
    Not_Gate_test();
    And_gate_test();
    Or_gate_test();


    return 0;
}
