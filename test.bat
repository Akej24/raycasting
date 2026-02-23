@echo off
cls

if not exist target mkdir target
del /q target\* > nul 2>&1

g++ test\tests.cpp -Itest -Isrc -std=c++17 -mconsole -O0 -g -o target\tests.exe

target\tests.exe
