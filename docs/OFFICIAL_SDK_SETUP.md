# Official NVIDIA DLSS SDK Setup

This project does not include NVIDIA's proprietary SDK headers, libraries, DLLs, or model data. DLSS SDK terms determine whether or where NVIDIA files may be redistributed.

## 1. Obtain the SDK

Use NVIDIA's official DLSS developer resources and register for SDK access where required:

- https://developer.nvidia.com/dlss
- https://developer.nvidia.com/rtx

Read the SDK license before using or distributing its files.

## 2. Add SDK files locally

Keep licensed SDK files outside this public repository if redistribution is not permitted, or add only redistributable files under a path ignored by Git.

Recommended local layout:

```text
third_party/nvidia_dlss/
  include/
  lib/
  bin/
```

Add `third_party/nvidia_dlss/` to `.gitignore` unless the license explicitly permits repository distribution.

## 3. Configure CMake

When the SDK is installed, configure a local SDK path:

```powershell
cmake -S . -B build -A x64 `
  -DNVIDIA_DLSS_SDK_ROOT="C:/path/to/nvidia-dlss-sdk"
cmake --build build --config Release
```

The CMake integration must remain disabled until SDK headers and import libraries are available.

## 4. Runtime requirements

The host machine needs:

- A DLSS-capable NVIDIA GPU
- A compatible NVIDIA driver
- The redistributable `nvngx_dlss.dll` and model data/license files required by the SDK
- A compatible D3D11 integration

Do not commit credentials, private access tokens, or proprietary SDK access files.

## 5. Game-specific integration

Far Cry 3 also requires:

- 32-bit or 64-bit executable identification
- DX11 device and swap-chain capture
- Internal render-resolution detection
- Scene color, depth, motion-vector, exposure, and camera-jitter availability
- HUD treatment
- Driver/feature initialization and fallback behavior

Once SDK files are available locally, the next implementation step is to replace the placeholder DLL entry point with a controlled DXGI/D3D11 hook and official SDK initialization path.
