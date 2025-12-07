@echo off
REM 1) Load Visual Studio 2022 Build Tools environment
call "%ProgramFiles(x86)%\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"

REM 2) Compile CUDA code with nvcc (MSVC in PATH now)
nvcc vecAdd.cu -o vecAdd.exe

echo.
echo Build complete! Run:
echo   vecAdd.exe
