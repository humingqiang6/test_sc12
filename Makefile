# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Source directory
SRCDIR = src

# Build directory
BUILDDIR = build

# Test directory
TESTDIR = test

# Executable name
TARGET = main

# Source files (adjust these based on your project)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)

# Test source files
TEST_SOURCES = $(wildcard $(TESTDIR)/*.cpp)

# Test object files
TEST_OBJECTS = $(TEST_SOURCES:$(TESTDIR)/%.cpp=$(BUILDDIR)/%_test.o)

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(BUILDDIR)/$(TARGET)

$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: build test_executable
	@echo "Running tests..."
	./$(BUILDDIR)/test_runner

test_executable: $(OBJECTS) $(TEST_OBJECTS)
	$(CXX) $(CXXFLAGS) $(OBJECTS) $(TEST_OBJECTS) -o $(BUILDDIR)/test_runner

$(BUILDDIR)/%_test.o: $(TESTDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Clean target
.PHONY: clean
clean:
	rm -rf $(BUILDDIR)
	@echo "Clean completed!"

# Create necessary directories
.PHONY: setup
setup:
	@mkdir -p $(BUILDDIR) $(SRCDIR) $(TESTDIR)