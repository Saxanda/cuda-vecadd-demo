# Simple CUDA Vector Addition (`vecAdd`)

Small CUDA C++ demo project that performs vector addition on the GPU and prints a sample result.

Tested on:

- Windows 10
- NVIDIA Quadro RTX 4000
- NVIDIA driver 581.80 (CUDA 13.0)
- CUDA Toolkit 12.4
- Visual Studio 2022 Build Tools (MSVC v143)

## What it does

- Allocates two vectors `A` and `B` of size 1M on the host.
- Initializes them as:
  - `A[i] = i`
  - `B[i] = 2 * i`
- Copies them to the GPU.
- Launches a CUDA kernel where each GPU thread computes:

```cpp
C[idx] = A[idx] + B[idx];
