# vkblood

A Linux Vulkan 1.0 to 1.4 loader (`libvulkan.so.1`), C/C++ header generator, and optional Blood wrapper written in [Blood](https://github.com/anomalyco/blood).

## Scope

- Linux-only partial Vulkan loader coverage (`x86_64` and `arm64`). Windows, macOS, and Android loaders are not implemented.
- Matches stock Vulkan GPU frame throughput because both loaders tail-jump directly into the GPU ICD.
- Does not replace `VK_LAYER_KHRONOS_validation`. C/C++ apps chain the Khronos validation layer through `libvulkan.so.1`, while `src/validate.blood` is an optional ~760-check subset for Blood API callers only.

## Install or build

Download a prebuilt Linux tarball (`x86_64` or `arm64`) from [Releases](https://github.com/obselate/vkblood/releases), extract it, and run any Vulkan app with `LD_LIBRARY_PATH="<extracted>/lib" <vulkan-app>`.

To build `libvulkan.so.1` and headers from source, install:

- [Blood](https://github.com/anomalyco/blood) (`0.0.25` or newer)
- `gcc` (used by `tools/xtask.blood`, interchangeable with `clang`)
- Khronos Vulkan XML registry files (`vk.xml` and `video.xml`, detected in `./registry/`, `/usr/share/vulkan/registry/`, or via `VK_XML` and `VIDEO_XML`)

Then run:

```bash
blood run tools/xtask.blood -- gen
blood run tools/xtask.blood -- build
```

This writes `libvulkan.so.1`, `libvulkan.so`, C/C++ headers, pkg-config files, and CMake config files to `dist/`.

To run a Vulkan application with the local build:

```bash
LD_LIBRARY_PATH="$PWD/dist/lib" <vulkan-app>
```

To run the verification suite:

```bash
blood run tools/xtask.blood -- check
```

## Draw validation layer

`VK_LAYER_BLOOD_draws` is an optional layer that checks draws, dispatches, and queue submits in any Vulkan app. The build writes it to `dist/`.

```bash
VK_LAYER_PATH="$PWD/dist/share/vulkan/explicit_layer.d" VK_INSTANCE_LAYERS=VK_LAYER_BLOOD_draws <vulkan-app>
```

Messages go to the app's debug messenger, or to stderr if it has none. The layer covers fewer rules than `VK_LAYER_KHRONOS_validation`, so use the Khronos layer for full coverage.

## Why it is not 100% Blood yet

Two current Blood `v0.0.26` compiler limits prevent building `libvulkan.so.1` with Blood alone:

- **Assembly trampolines (`asm_trampolines/vk_trampolines.S`)**: Blood has no inline assembly, `@naked` functions, or guaranteed `musttail` indirect C calls. Exported Blood functions that invoke a C function pointer wrap every call in `_setjmp` trap handling, whereas Vulkan loader dispatch needs a 2-instruction tail-jump into the GPU driver without touching arguments or return values.
- **External linker (`gcc` or `clang`)**: `blood build --emit cdylib` does not set a Linux ELF `DT_SONAME` (`libvulkan.so.1`) and forces a closed linker version script that hides native object symbols and exports 5 Blood runtime hooks. The build therefore compiles Blood to a static library (`libblood_vulkan_core.a`) and links the final shared library with `gcc` (compatible with `clang`).

See Section 5 of [CONTRIBUTING.md](CONTRIBUTING.md) for the Blood compiler source references.

## References

- [Contributing and Architecture Guide](CONTRIBUTING.md)
- [Blood Programming Language](https://github.com/anomalyco/blood)
- [Khronos Vulkan Registry (`vk.xml`)](https://github.com/KhronosGroup/Vulkan-Docs)
- Dual-licensed under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE)
