# Far Cry 3 DLSS Mod

**Status: source-only alpha scaffold. This is not a working DLSS mod.**

The project contains a placeholder Windows DLL entry point and a reversible V-Sync config tweak. The DLL does not hook Far Cry 3, initialize Streamline/DLSS, or upscale frames. Do not copy the build output into the game directory.

## What this release contains

- CMake/C++ project scaffold
- A PowerShell helper to disable in-game V-Sync, with a backup and `-WhatIf` preview
- Notes on the future rendering integration
- No compiled mod binary and no bundled NVIDIA/Streamline SDK files

## Apply the V-Sync tweak

Close the game, then run in PowerShell:

```powershell
.\tools\Set-FarCry3VSync.ps1 -WhatIf
.\tools\Set-FarCry3VSync.ps1
```

The script updates only `RenderProfile/VSync` in `GamerProfile.xml` and saves a timestamped backup beside it. To undo the change, close the game and copy that backup over `GamerProfile.xml`. If the config is in a non-default location, pass `-ConfigPath 'C:\path\to\GamerProfile.xml'`.

Disabling V-Sync can cause screen tearing and does not guarantee higher FPS if the game is CPU- or engine-limited. Use the in-game graphics menu for quality settings; this helper intentionally does not write undocumented graphics or frame-cap values.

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
