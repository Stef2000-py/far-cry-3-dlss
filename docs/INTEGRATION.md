# Integration Plan

## Phase 1: Game capture

Identify the executable architecture and DX11 device creation path. Confirm the render width, height, target format, present path, and any startup process for loading into the game.

## Phase 2: Frame capture

Capture or redirect:

- The color/scene render target
- Depth
- Motion vectors
- Exposure
- Jitter offset
- Render scale and output dimensions
- HUD and post-processing resources

## Phase 3: DLSS SDK integration

Use an official SDK distribution and initialize it with the resolved device. Keep SDK binaries and model data out of the repository unless redistribution is explicitly licensed.

## Phase 4: Presentation

Upscale after scene rendering and before HUD/compositing if the game's pipeline makes that boundary identifiable. Otherwise, integrate at the final back-buffer stage and verify HUD sharpness and stability.

## Open compatibility questions

- 32-bit or 64-bit executable
- DX11 feature level
- Exclusive/fullscreen or borderless behavior
- Motion-vector availability
- Depth reconstruction support
- Internal rendering resolution path
