# Far Cry 3 DLSS Mod

**Status: source-only alpha scaffold. This is not a working DLSS mod.**

The project currently contains only a placeholder Windows DLL entry point. It does not hook Far Cry 3, initialize Streamline/DLSS, or upscale frames. Do not copy the build output into the game directory.

## What this release contains

- CMake/C++ project scaffold
- Notes on the future rendering integration
- No compiled mod binary and no bundled NVIDIA/Streamline SDK files

GitHub's automatically generated source archives can be downloaded from the Releases page. A usable mod release will come later, after the game-specific rendering integration is implemented and tested.

## Requirements to build this scaffold

- Windows
- Visual Studio 2022 with the **Desktop development with C++** workload, or equivalent MSVC Build Tools
- CMake 3.21 or newer (available as a Visual Studio component or standalone)

Visual Studio and CMake are needed only to build from source. They are not required to download the source archive. A future prebuilt release should not require them just to run the mod.

## Build

From a Visual Studio Developer PowerShell, configure and build for x64:

```powershell
cmake -S . -B build -A x64
cmake --build build --config Release
```

This produces a scaffold DLL only; it is not installable or functional in Far Cry 3. Game architecture still needs to be verified before choosing x64 or Win32 for a real mod.

## SDK status

The Streamline SDK is not currently connected to this CMake project. Supplying an SDK path does not change this alpha build. See [`docs/OFFICIAL_SDK_SETUP.md`](docs/OFFICIAL_SDK_SETUP.md) for what the supplied Streamline folder is and how to keep it local.

Do not distribute proprietary NVIDIA SDK headers, binaries, or model data unless their licenses permit it.
