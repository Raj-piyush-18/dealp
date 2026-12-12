@echo off
cd /d "%~dp0"
set PATH=C:\msys64\ucrt64\bin;%PATH%
C:\msys64\ucrt64\bin\gcc.exe -O2 -c backend\sqlite3.c -o backend\sqlite3.o
if errorlevel 1 exit /b 1
C:\msys64\ucrt64\bin\g++.exe -std=c++17 -O2 -static -static-libgcc -static-libstdc++ -Ibackend backend\main.cpp backend\sqlite3.o -lws2_32 -lbcrypt -o backend\server.exe
if errorlevel 1 exit /b 1
echo Build complete. Run start.bat
