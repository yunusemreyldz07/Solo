CXX := g++
CXXFLAGS := -O3 -std=c++23 -ffast-math -flto -flto-partition=one -march=native -pthread
STRIP := strip

ifeq ($(OS),Windows_NT)
    EXE ?= Solo.exe
    LINKER := -static -static-libgcc -static-libstdc++ -s
    CLEAN := cmd /C "if exist $(EXE) del /Q $(EXE) & if exist *.o del /Q *.o"
else
    EXE ?= Solo
    LINKER := -lm -s
    CLEAN := rm -f $(EXE) $(EXE).exe *.o
endif


SOURCES := main.cpp \
           uci.cpp \
           board.cpp \
           movegen.cpp \
           movepicker.cpp \
           search.cpp \
           evaluation.cpp \
           bitboard.cpp \
           history.cpp \
           nnue.cpp \
           datagen.cpp

build: $(EXE)

$(EXE): $(SOURCES)
	$(CXX) $^ $(CXXFLAGS) -o $(EXE) $(LINKER)
	@echo "Solo binary was successfully created."

clean:
	@$(CLEAN)
	@echo "Removed solo binaries."
