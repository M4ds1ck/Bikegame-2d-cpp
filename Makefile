# This Makefile assumes MSYS2 UCRT64 SFML is installed
CXX = g++
CXXFLAGS = -std=c++17 -I/ucrt64/include
LDFLAGS = -L/ucrt64/lib -lsfml-graphics -lsfml-window -lsfml-audio -lsfml-system
TARGET = main

all: $(TARGET)

$(TARGET): main.o
	$(CXX) -o $(TARGET) main.o $(LDFLAGS)

main.o: main.cpp
	$(CXX) -c main.cpp -o main.o $(CXXFLAGS)

clean:
	rm -f $(TARGET) *.o
