# CLion Nova BOF Template

A reusable project template for developing [Beacon Object Files (BOFs)](https://hstechdocs.helpsystems.com/manuals/cobaltstrike/current/userguide/content/topics/beacon-object-files_main.htm) in JetBrains CLion, using CMake or per-example build scripts. Derived from the Cobalt Strike [BOF template](https://github.com/Cobalt-Strike/bof_template).

> **Authorised use only.** BOFs produced with this template are for use in authorised red team engagements and security research only. Do not deploy against systems you do not own or have explicit written permission to test. Provided as is, with no warranty. You assume all responsibility for how you use it.

---

## Features

- **CMake integration**: a top-level `CMakeLists.txt` that builds BOF object files
- **Build scripts**: `build.sh` / `build.bat` in each example for 32-bit and 64-bit targets
- **Cobalt Strike Aggressor scripts**: `.cna` loader scripts for the examples (all except `helloWorld`)
- **Example BOFs**: several ready-to-reference examples covering common patterns
- **Test suite**: test BOFs for the Beacon API, with a Cobalt Strike test runner

---

## Repository structure

```
.
├── CMakeLists.txt          # Top-level CMake configuration
├── beacon.h                # Cobalt Strike Beacon API header
├── src/
│   └── user_bof.c          # Placeholder for your own BOF code
├── examples/               # One BOF project per folder (see Examples reference)
└── tests/
    ├── src/                # Test BOFs (integer, string, format, output, etc.)
    ├── build.sh            # Compiles the test BOFs
    └── bof_test_runner.cna # Cobalt Strike test runner
```

Each example directory contains:
- one or more `.c` BOF sources
- `<name>.cna`: Aggressor script to load and invoke the BOF in Cobalt Strike (not in `helloWorld`)
- `build.sh`: cross-compiles to `.o` for both architectures
- `build.bat`: compiles to `.o` with MSVC, for the architecture of the Developer Command Prompt

---

## Getting started

### Prerequisites

- JetBrains CLion, or CMake 3.15 or later
- `mingw-w64` on Linux and macOS: `brew install mingw-w64` / `apt install mingw-w64`
- Cobalt Strike (for `.cna` scripts and live testing)

### Clone

```bash
git clone https://github.com/incendiary/CLion-nova-bof-template.git
cd CLion-nova-bof-template
```

### Open in CLion

```bash
clion .
```

### Write your BOF

Add your logic to `src/user_bof.c` (entry point `void go(char *args, int alen)`), then build:

```bash
cmake -B build -S .
cmake --build build   # produces build/user_bof.x64.o and build/user_bof.x86.o
```

Each `.c` file in `src/` is a separate BOF. The same build also compile-checks the examples and tests. On Windows, the `.o` files are written only if both mingw-w64 compilers are on `PATH`.

### Build an example

```bash
cd examples/cs_beacon_info
./build.sh       # produces cs_beacon_info.x64.o and cs_beacon_info.x86.o
```

Load the `.o` file into Cobalt Strike via the corresponding `.cna` Aggressor script.

### Build the test suite

```bash
cd tests
./build.sh       # compiles the test BOFs into tests/obj/
```

The script only compiles. To run the tests, load `bof_test_runner.cna` into a live Cobalt Strike instance.

---

## Examples reference

| Example | Description |
|---------|-------------|
| `hello` / `helloWorld` | Minimal "Hello World" — good starting point |
| `demo` | Basic demo with argument parsing |
| `cs_beacon_info` | Dumps Beacon's memory allocation map, heap records, and sleep mask |
| `cs_beacon_syscalls` | Enumerates syscall numbers and jump addresses exposed through Beacon's API |
| `cs_format_example` | Demonstrates `BeaconFormatAlloc` / `BeaconFormatPrintf` / `BeaconFormatToString` |
| `cs_key_value` | Passes structured key-value data from Aggressor to the BOF |
| `cs_read_virtual_memory` | Demonstrates Beacon's virtual memory read API |
| `calc_popup` | Shows how to import a Win32 API from a BOF |

---

## Credits and licence

Derived from https://github.com/Cobalt-Strike/bof_template, licensed under Apache-2.0. `beacon.h`, the examples other than `calc_popup`, and the tests come from that project. This project adds the CMake build, `src/user_bof.c`, `examples/calc_popup/`, and the CI and repository configuration.

Upstream files changed here: `README.md`, `tests/build.sh`, and `.gitignore`.

This project is also licensed under Apache-2.0: see [LICENSE](LICENSE).

---

## Roadmap

- Code quality pass

> This project was uplifted for public release with the assistance of Claude (Anthropic).
> Things should work, but some paths may not have been fully re-tested. PRs and fixes welcome.
