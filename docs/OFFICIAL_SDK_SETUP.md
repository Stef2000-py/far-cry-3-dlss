# Streamline SDK Setup (Not Yet Integrated)

The project does not currently initialize Streamline or DLSS. This alpha scaffold does not consume any SDK path, and the instructions below are for keeping the SDK ready for a future integration—not for enabling DLSS today.

## The folder shown in your screenshot

The extracted `streamline-sdk-v2.14.16` directory is the **Streamline SDK root**. Use the root folder, not its `bin` or `bin/x64` child, when a future CMake integration asks for it. For example:

```text
C:\Program Files (x86)\Steam\steamapps\common\Far Cry 3\bin\streamline-sdk-v2.14.16
```

It is preferable to keep development SDK files outside the game installation, for example `C:\dev\streamline-sdk-v2.14.16`. The SDK is used during development; do not copy its contents into the game directory as a mod installation step.

## Important for this alpha

The current `CMakeLists.txt` has no `STREAMLINE_SDK_ROOT` or `NVIDIA_DLSS_SDK_ROOT` option. Passing either option to CMake now would have no effect. Do not use the older `-DNVIDIA_DLSS_SDK_ROOT=...` example or expect it to enable DLSS.

Keep the SDK outside the repository or under an ignored local-only directory unless its license explicitly permits redistribution. Do not commit proprietary headers, libraries, DLLs, model data, or credentials.

## What a working integration still needs

- Identify the Far Cry 3 executable architecture and graphics API/runtime behavior.
- Connect Streamline to the game's actual D3D rendering path and establish that the required inputs are available.
- Initialize an officially licensed and compatible DLSS feature/runtime.
- Test installation, fallback behavior, and image quality in the game.

The alpha's placeholder DLL is not a game proxy and must not be copied into the game folder. Visual Studio with C++ tools and CMake are needed to build this source scaffold; end users of a future prebuilt release should not need them merely to run the mod.
