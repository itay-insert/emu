g++ -O2 -Iinclude -c main.cpp -o main.o
g++ -O2 -Iinclude -c basics.cpp -o basics.o
g++ -O2 -Iinclude -c tests.cpp -o tests.o
g++ -O2 -Iinclude -c wiring.cpp -o wiring.o


g++ *.o -o emu

rm *.o