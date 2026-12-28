# Contributing to vkblood

This guide covers repository conventions, layout, common workflows, and pull request verification for human contributors and coding agents.

## 1. Conventions

- **Stack**: Runtime code, validators, tests, code generators, and task automation are written in Blood (`.blood`). Low-level C ABI tail-jump trampolines live in GNU assembly (`.S`). `blood build --emit staticlib` produces `libblood_vulkan_core.a`, and an external C/assembly linker driver (`gcc` in `tools/xtask.blood`, interchangeable with `clang`) assembles `asm_trampolines/vk_trampolines.S` and links `libvulkan.so.1` (see Section 5). No C, Python, bash, or `make`.
- **Toolchain**: Verified on Blood `v0.0.25` and `v0.0.26` (no hard `toolchain:` pin in `package.blood` so newer compiler releases remain usable).
- **Regular files only**: Blood's package loader rejects symbolic links inside the package tree. Copy staged artifacts into `dist/` rather than symlinking them.
- **Generated files**: Do not edit generated outputs by hand. Update `tools/gen_vk/src/` and run `blood run tools/xtask.blood -- gen`.
  - Generated files: `src/vk_abi.blood`, `src/vk_dispatch.blood`, `src/cabi_slots.blood`, `src/cabi_syms.blood`, `src/vk_stateless_val.blood`, `src/vk_schema_rules.blood`, `pkg/abi/vk_abi.blood`, `pkg/draws/vk_next.blood`, `asm_trampolines/vk_trampolines.S`, `dist/include/vulkan/*.h`, `dist/include/vk_video/*.h`.
- **Registry source**: `blood run tools/xtask.blood -- gen` resolves `vk.xml` and `video.xml` from `VK_XML` / `VIDEO_XML` env vars, `./registry/`, or `/usr/share/vulkan/registry/`. CI pins `VULKAN_DOCS_TAG` in `.github/workflows/ci.yml` so generated output stays deterministic across distributions.
- **Licensing and provenance**: Target dual `MIT OR Apache-2.0` to match Khronos `vk.xml` and `video.xml`. Generate bindings, headers, and schema validators solely from Khronos XML. Do not copy or translate source code from `KhronosGroup/Vulkan-ValidationLayers` or commit vendor driver binaries. Full spec coverage is checked by chaining `VK_LAYER_KHRONOS_validation` as an external runtime layer in CI.

## 2. Repository Layout

| Path | Responsibility | Edited Manually |
| :--- | :--- | :--- |
| `tools/xtask.blood` | Pure-Blood task runner for `gen`, `build`, `test`, `bench`, `check`, `clean` | Yes |
| `tools/gen_vk/src/xml.blood` | Single-pass arena-indexed XML DOM parser | Yes |
| `tools/gen_vk/src/main.blood` | Single source of truth for custom exports; emits ABI, dispatch, slots, symbol lookup, `.S` trampolines, stateless checks, and schema rules | Yes |
| `tools/gen_vk/src/c_headers.blood` | Emits standalone Vulkan C/C++ headers under `dist/include/` | Yes |
| `src/cabi.blood` | `libvulkan.so.1` loader, multi-ICD dispatch, surface unwrapping, layer chaining | Yes |
| `src/layer_chain.blood` | Standard Linux ICD and layer manifest discovery | Yes |
| `src/validate.blood` | Optional Blood-API-only validation subset (~760 checks), SPIR-V checks, Sync2 hazard tracker, schema hooks (not a C ABI VVL replacement) | Yes |
| `src/spirv.blood` | Blood SPIR-V bytecode reflection | Yes |
| `src/safe.blood` | Optional Blood-only linear handle wrappers (`LinearBuffer`, `LinearImage`, `LinearFence`) | Yes |
| `src/wsi_wayland.blood` | Native Wayland client WSI bindings | Yes |
| `src/c_mem.blood` | Bump-slab `CScratch` allocator for C interop | Yes |
| `pkg/abi/` | Standalone Vulkan ABI package used by the draw layer | Yes, except `vk_abi.blood` |
| `pkg/draws/` | `VK_LAYER_BLOOD_draws`, the draw, dispatch, and submit validation layer | Yes, except `vk_next.blood` |
| `pkg/draws_proof/` | Fault cases for the draw layer, run by Gate 7 | Yes |
| `src/layout_tests.blood` | Struct size, alignment, and dispatch layout tests | Yes |
| `src/validate_tests.blood` | Validation, schema reflection, epoch-cache, and live ICD tests | Yes |

## 3. Common Workflows

### Adding a Vulkan Extension, Export, or Loader Wrapper

1. Add the extension name to `is_target_extension` in `tools/gen_vk/src/main.blood`.
2. Add instance-level commands (`VkInstance` or `VkPhysicalDevice` first parameter) to `is_inst_level_cmd`. Leave device-level commands out.
3. If the command needs custom loader logic (handle unwrapping, layer chaining, or stubs):
   - Add one entry to `custom_cabi_specs()` in `tools/gen_vk/src/main.blood` (specifies `name`, `scope` bootstrap/instance/device, and optional terminator C symbol). This automatically updates `is_custom_cabi` and regenerates `src/cabi_syms.blood`.
   - Implement the `@export("vk...")` entrypoint (and `@c_fn("blood_term_...")` terminator when needed) in `src/cabi.blood`.
   - Unwrap `BloodSurfaceObj` via `unwrap_surface_for_icd(surface, icd_idx)` before invoking an ICD.
   - Read ICD dispatch pointers through `pd_icd_disp(pd)` so active layers cannot recurse through a replaced dispatch table.
   - In `term_create_swapchain`, invoke `dstate.icd_create_sw_fp` directly rather than reading the potentially wrapped `dsp` slot.
   - Keep loader-only extension entrypoints (such as debug utils and debug report creation) out of ICD terminators.
4. Run `blood run tools/xtask.blood -- gen`. If you changed `BloodDeviceState`, `BloodInstanceObj`, `BloodPdState`, or `BloodSurfaceObj`, update `src/layout_tests.blood`.

### Adding a Validation Check

1. **Registry-derived checks (preferred)**: Add emission logic in `tools/gen_vk/src/main.blood` targeting `src/vk_stateless_val.blood` or `src/vk_schema_rules.blood`. Keep generated checks free of allocator effects and restrict `std.Unsafe` to `pNext` traversal.
2. **Stateful runtime checks**: Implement in `src/validate.blood`.
   - Increment `v.state_epoch` in every mutator that changes tracked `cmd_buffers`, `pipelines`, `pipeline_layouts`, `buffers`, or fence state.
   - Mark hot-path draw checks `@inline(always)` and error-formatting helpers `@cold`.
   - Avoid locks or map lookups on the cached fast path of `check_draw_indexed_full`.
3. Add a deterministic unit test in `src/validate_tests.blood` covering pass and fail cases and checking the returned rule name.

### Changing the Draw Layer

1. Edit `pkg/draws/`. To hook another command, add it to `DRAW_LAYER_HOOKS` in `tools/gen_vk/src/main.blood` and run `gen`.
2. Keep the hash in `draws_find` (`pkg/draws/state.S`, both architectures) equal to `bucket()` in `pkg/draws/store.blood`.
3. Add a fault case to `pkg/draws_proof/main.blood`. Gate 7 fails unless each case reports exactly its own rule.

### Modifying C/C++ Header Emission

1. Edit `tools/gen_vk/src/c_headers.blood`.
2. Run `blood run tools/xtask.blood -- gen && blood run tools/xtask.blood -- check` to verify strict C11/C++20 compilation with no system Vulkan header leaks.

## 4. Verification and Pull Requests

Use the native `blood` CLI for day-to-day checks and `tools/xtask.blood` for codegen, shared library linking, and full verification (automatically locates `blood` on `PATH` or `~/.blood/bin/blood`):

```bash
blood check                               # typecheck and ownership check
blood test                                # run Blood unit and live ICD tests
blood lint                                # run soundness, style, and dead-code lints
blood run tools/xtask.blood -- gen        # rebuild generator and regenerate Blood/asm/header outputs
blood run tools/xtask.blood -- build      # build libvulkan.so.1 and stage dist/
blood run tools/xtask.blood -- check      # run all local verification gates (including chained Khronos VVL)
blood run tools/xtask.blood -- bench      # optional: run GPU benchmark and 24-case fault proof on available GPU
blood run tools/xtask.blood -- clean      # remove generated build artifacts and dist/
```

Override registry inputs with `VK_XML=/path/to/vk.xml VIDEO_XML=/path/to/video.xml blood run tools/xtask.blood -- gen` if your system registry version differs from the pinned tag in `.github/workflows/ci.yml`.

PR checklist:
- [ ] `blood run tools/xtask.blood -- check` passes locally (for headless environments, `CI_HEADLESS=1 blood run tools/xtask.blood -- check`).
- [ ] Generated files match `blood run tools/xtask.blood -- gen` output with no manual edits.
- [ ] Distinct new behavior is covered by a test in `src/validate_tests.blood` or `src/layout_tests.blood`.
- [ ] Hot-path changes (`src/validate.blood`, `src/c_mem.blood`, `src/bench_main.blood`, `asm_trampolines/vk_trampolines.S`) include before/after `blood run tools/xtask.blood -- bench` results in the PR description.

## 5. Blood Compiler Limitations and External Linker (`gcc` / `clang`)

All source citations below were verified against `anomalyco/blood` `v0.0.26` (`#5e39bf1d`).

### Why `blood build --emit cdylib` Cannot Link `libvulkan.so.1`

| Limitation | Evidence in `anomalyco/blood` `v0.0.26` | Impact |
| :--- | :--- | :--- |
| No Linux ELF `DT_SONAME` | `compiler/drive_core/link_policy.blood` (`link_argv_with_ver`, lines 2134-2140) only passes `-Xlinker --soname=<base>` when `target.is_android()`, never on Linux ELF. `compiler/drive_core/workspace/manifest/parse.blood` (`pkg_link_ok`, lines 565-581) restricts `ffi.linux.ld_flags` to `-pthread`, `-L<dir>`, and `-Wl,-rpath,<dir>`, rejecting `-Wl,-soname,libvulkan.so.1` with `ManifestError.UnsafeLink`. `pkg/binfmt/patch.blood` only patches equal-length windows inside existing executable `PT_LOAD`/`.text` sections and cannot insert a `DT_SONAME` dynamic entry. | Programs linked with `-lvulkan` fail to record the standard Linux Vulkan loader SONAME `libvulkan.so.1`. |
| Forced closed ELF `--version-script` | `compiler/drive_core/toolchain/link_exec.blood` (line 967) and `compiler/drive_core/link_policy.blood` (`cdylib_export_allowlist_for`, `cdylib_elf_version_script_prefixed`, lines 1611-1652 and 2141-2142) unconditionally pass `-Xlinker --version-script=<ver>` exporting only Blood `@export` symbols plus 5 runtime hooks (`blood_thread_enter`, `blood_thread_leave`, `blood_last_trap_code`, `blood_last_trap_msg`, `blood_cdylib_last_trap`, or `<rt_prefix>_*`), with `local: *` hiding everything else. Custom `-Wl,--version-script=...` and `-Wl,--whole-archive` in `ffi.linux.ld_flags` are rejected by `pkg_link_ok` with `ManifestError.UnsafeLink`. | All 261 Vulkan exports defined in `asm_trampolines/vk_trampolines.S` are forced local, and the 5 Blood runtime hooks cannot be suppressed from the public symbol table. |
| No built-in ELF shared-library linker and C/ObjC-only `c_sources` | `compiler/drive_core/toolchain/linux_clang.blood`, `link_exec.blood`, and `direct_ld.blood` invoke external `clang` 16+ (or `ld.lld`/`mold` configured via `clang -###`). `compiler/emit/native/compile.blood` (`native_cc_argv`, lines 41-63) compiles `Ffi.Link.c_sources` via `clang -c -MD -MF` with `-Xclang -header-include-file` for C/Objective-C `.c`/`.m` files. | Blood cannot self-link an ELF `.so` without an external compiler/linker driver, and even if `.S` compiled through `c_sources`, the closed `cdylib` version script would hide its exports. |

### Why `asm_trampolines/vk_trampolines.S` Cannot Be Replaced by Pure Blood `@export`

- **No inline assembly or `@naked` functions**: `compiler/syntax/parse/attr.blood` and `compiler/syntax/parse/item.blood` expose no user-facing `asm`, global assembly, or `@naked` attribute.
- **No guaranteed indirect C tail calls (`musttail`)**: `docs/guide/traps.md` documents no guaranteed tail calls. `compiler/llvm/ffi/ccall.blood` (`c_emit_call_inst`, lines 827-870) lowers every `extern service` and `@indirect` call as a plain LLVM `call`, never `musttail call` (`compiler/llvm/body/tail_fail.blood` only covers Blood-to-Blood fallible result-enum forwarding).
- **Mandatory `_setjmp` trap firewall on `@export` FFI calls**: `compiler/check/sig/node/export.blood` (`sn_export_check`, lines 478-480) forbids `@indirect` `extern service` in `@export` `needs` (requiring an inner `provide`). `compiler/llvm/unit/export.blood` (`export_op_is_scope_free` lines 19-91, `export_fn_is_pure_rec` lines 213-244, wrapper emission lines 940-1130) and `compiler/llvm/ffi/cdylib_embed.blood` (lines 20-51) disqualify functions with `provide` or foreign calls from the pure-leaf fast path. Every exported wrapper calling an ICD pointer emits `@__blood_export_enter`, `_setjmp`, TLS save/restore, and `@__blood_export_leave` per call instead of the 2-instruction `movq (%rdi), %rax` / `jmpq *off(%rax)` (or `ldr x16, [x0]` / `ldr x16, [x16, #off]` / `br x16`) tail-jump that preserves arbitrary C ABI arguments and return values untouched.
- **Even with `@export` wrappers, an external link step remains necessary**: Modeling all 269 exported C ABI signatures in Blood `@export` wrappers and accepting `_setjmp` overhead still would not fix the missing Linux `DT_SONAME` or the forced 5 runtime hook exports in `blood build --emit cdylib`.

### `gcc` vs `clang`

`tools/xtask.blood` invokes `gcc -shared` to assemble `asm_trampolines/vk_trampolines.S` and link `libblood_vulkan_core.a` into `libvulkan.so.1`. `clang -shared` accepts the same flags and works identically (Blood itself already requires `clang` 16+ on Linux). `tools/xtask.blood -- check` also invokes `gcc` and `g++` in Gates 5 and 8 to verify strict C11/C++20 compilation of the emitted Vulkan headers.

### What Upstream Blood Would Need to Remove the External Link Step

1. Linux ELF `--soname` support on `blood build --emit cdylib`.
2. Opt-in export control on `cdylib` (custom version script or exporting native object symbols without forcing the 5 `blood_*` runtime hooks).
3. `.S` assembly input support, or `@naked` functions with guaranteed `musttail` indirect C calls and no `_setjmp` trap frame.
