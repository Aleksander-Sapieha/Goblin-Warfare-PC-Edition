
WINPATH = build/windows/goblin-warfare.exe
LINPATH = build/linux/goblin-warfare

SRC = src/Goblin.cpp src/Player.cpp src/save.cpp src/ModLoader.cpp src/ItemRegistry.cpp src/PluginLoader.cpp
SRC_C = src/SDD/sdd.c src/SDD/sdd_lexer.c src/SDD/sdd_parser.c
SRC_MM = src/Source.mm

CC = gcc
CXX = g++
WIN_CC = x86_64-w64-mingw32-gcc
WIN_CXX = x86_64-w64-mingw32-g++

CPPFLAGS = -IModSDK
SDK = src/ModSDK

LIN_OBJ = $(patsubst src/%.cpp,build/linux/%.o,$(SRC))
LIN_C_OBJ = $(patsubst src/SDD/%.c,build/linux/SDD/%.o,$(SRC_C))
LIN_MM_OBJ = build/linux/Source.o

.PHONY: all linux windows clean

all: linux
	@echo "Make All Finished"

linux: $(LINPATH)

$(LINPATH): $(LIN_OBJ) $(LIN_C_OBJ) $(LIN_MM_OBJ)
	$(CXX) $^ -ldl -lobjc -o $@

build/linux/%.o: src/%.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) -c $< -o $@

build/linux/SDD/%.o: src/SDD/%.c
	@mkdir -p $(dir $@)
	$(CC) -c $< -o $@

$(LIN_MM_OBJ): $(SRC_MM)
	@mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) -x objective-c++ -c $< -o $@

windows:
	@echo "Windows target not yet configured"
	@echo "Make Windows Finished"

clean:
	rm -rf build/linux
	rm -rf build/windows
	rm -f "mods/Dragon Mod/enemies.so" "mods/Dragon Mod/enemies.dll"
	@echo "make clean finished"

