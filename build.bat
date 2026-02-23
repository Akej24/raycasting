@echo off

cls

if not exist .\target\ (
    mkdir .\target
)

del /q /s .\target\* > nul

:: g++ .\src\main.cpp .\src\adapters\sdl\*.h .\src\engine\*.h .\src\game\*.h .\src\utils\*.h -Isrc -Isrc\libs\sdl\include -Lsrc\libs\sdl\lib -lmingw32 -lSDL3 -lpsapi -o .\target\app.exe
g++ .\src\main.cpp -Isrc -Isrc\libs\sdl\include -Lsrc\libs\sdl\lib -lmingw32 -lSDL3 -lpsapi -o .\target\app.exe

copy .\src\libs\sdl\bin\SDL3.dll .\target\ > nul
.\target\app.exe

