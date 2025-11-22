# Fall 2025 OPERATING SYSTEMS (CS-33211-001)
# Programming Assignment #2
# Makefile for Programming Assignment #2
# Archie Horne

msg:
	@echo 'Targets are:'
	@echo 'ARGS= make run 	- Compiles main with inputed ARGS, text file name within the input folder, then outputs main.o'
	@echo 'make runDefult 	- Compiles main with the defult text files found within the input folder then outputs main.o'
	@echo 'make clean		- removes all .o files'


# Variables
#
CXX = g++
CXXFLAGS = -std=c++11 -Wall
TARGETS = main
SOURCES = main.cpp
OBJECTS = $(SOURCES:.cpp=.o)


# Used when running 'run' command
#
all: $(TARGETS)

$(TARGETS): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $<



# Compiles and outputs main
#
run: $(TARGETS)
	./$(TARGETS) $(ARGS) 


# Removes all .o files
#
clean:
	rm -f $(OBJECTS) $(TARGET)

