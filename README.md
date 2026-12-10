# Far Cry 3 DLSS Mod

A work-in-progress DXGI/D3D11 upscaling mod project for the PC version of Far Cry 3.

## Status

This repository currently provides the project scaffold. It does not contain a functioning DLSS integration yet.

Far Cry 3 uses DX11, so the final mod needs to:

1. Load alongside the game as a proxy or injected DLL.
2. Capture render-target, depth, motion-vector, and HUD-resource state from Dunia 2.
3. Render the game at a lower resolution.
4. Submit the required inputs to NVIDIA DLSS through `nvngx.dll`.
5. Present the upscaled result at the output resolution.

These steps require game-specific testing and an official NVIDIA DLSS SDK integration.

## Requirements

- Windows
- Visual Studio 2022 or Build Tools with C++ workload
- CMake
- NVIDIA GPU supported by DLSS
- NVIDIA Game Ready or Studio driver
- Latest NVIDIA DLSS SDK and SDK license terms
- A legally owned Far Cry 3 PC installation

## Build

```powershell
cmake -S . -B build -A x64
cmake --build build --config Release
```

For the 32-bit PC executable, configure Win32 instead:

```powershell
cmake -S . -B build -A Win32
cmake --build build --config Release
```

Do not distribute proprietary NVIDIA SDK headers, binaries, or model data unless their licenses permit it.

## Project layout

- `src/` - DLL entry point and future DX11 hooks
- `docs/` - integration notes and compatibility information
- `tests/` - future headless/configuration tests

## Safety

Back up the game directory before testing. The project should remain isolated from game files and Ubisoft Connect data.