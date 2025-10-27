# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)
TARGET = main

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build
	@echo "Running tests..."
	@if [ -f ./test ]; then \
		./test; \
	else \
		echo "No test executable found. Building and running tests..."; \
		if [ -f test.cpp ]; then \
			$(CXX) $(CXXFLAGS) test.cpp -o test $(LDFLAGS); \
			./test; \
		else \
			echo "No test.cpp file found. Skipping tests."; \
		fi \
	fi

# Clean target
clean:
	@echo "Cleaning build files..."
	rm -f $(OBJECTS) $(TARGET) test
	@echo "Clean completed!"

# Help target
help:
	@echo "Available targets:"
	@echo "  build - Compile the project"
	@echo "  test  - Run tests"
	@echo "  clean - Remove build artifacts"
	@echo "  all   - Build the project (default)"
	@echo "  help  - Show this help message"

.PHONY: all build test clean help