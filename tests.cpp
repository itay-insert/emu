#include <stdio.h>
#include "basics.hpp"


void Not_Gate_test(void) {
    bool a, b;
    a = false;
    printf("Not gate test:\n");
    printf("Input: %d Output: %d\n", (int)a, (int)not_gate(a));

    a = true;
    printf("Input: %d Output: %d\n", (int)a, (int)not_gate(a));

}



void And_gate_test(void) {
    bool a, b;
    printf("and gate test:\n");

    a = false;
    b = false;
    printf("a: %d b: %d Out: %d\n", (int)a, (int)b, (int)and_gate(a, b));

    a = true;
    b = false;
    printf("a: %d b: %d Out: %d\n", (int)a, (int)b, (int)and_gate(a, b));


    b = true;
    a = false;
    printf("a: %d b: %d Out: %d\n", (int)a, (int)b, (int)and_gate(a, b));


    a = true;
    b = true;
    printf("a: %d b: %d Out: %d\n", (int)a, (int)b, (int)and_gate(a, b));

}



void Or_gate_test(void) {
    bool a, b;
    printf("Or gate test:\n");

    a = false;
    b = false;
    printf("a: %d b: %d Out: %d\n", (int)a, (int)b, (int)or_gate(a, b));

    a = true;
    b = false;
    printf("a: %d b: %d Out: %d\n", (int)a, (int)b, (int)or_gate(a, b));


    b = true;
    a = false;
    printf("a: %d b: %d Out: %d\n", (int)a, (int)b, (int)or_gate(a, b));


    a = true;
    b = true;
    printf("a: %d b: %d Out: %d\n", (int)a, (int)b, (int)or_gate(a, b));

}