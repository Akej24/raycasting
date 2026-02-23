CXX=g++
CXXFLAGS=-Isrc -Isrc/libs/sdl/include -std=c++17 -O2
LDFLAGS=-Lsrc/libs/sdl/lib -lmingw32 -lSDL3 -lpsapi

SRC=src/main.cpp
APP=target/app.exe

all: run

$(APP): $(SRC)
	if not exist target mkdir target
	$(CXX) $(SRC) $(CXXFLAGS) $(LDFLAGS) -o $(APP)
	copy src\libs\sdl\bin\SDL3.dll target\

run: $(APP)
	$(APP)

clean:
	if exist target rmdir /s /q target
