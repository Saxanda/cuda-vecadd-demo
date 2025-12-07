cmake_minimum_required(VERSION 3.21)
project(vecAdd LANGUAGES CUDA CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CUDA_STANDARD 17)

# Enable separable compilation (safer for bigger projects)
set(CMAKE_CUDA_SEPARABLE_COMPILATION ON)

add_executable(vecAdd vecAdd.cu)

# Architecture for Quadro RTX 4000 (Turing, SM 7.5)
set_target_properties(vecAdd PROPERTIES
    CUDA_ARCHITECTURES 75
)
