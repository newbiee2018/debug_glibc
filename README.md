# debug_glibc

Prebuilt glibc packages with debug symbols and bundled source for quick libc source-level debugging across versions `2.19` through `2.38`, for both `i686` and `amd64`.

This repository is intended for:

- glibc source debugging in `gdb`
- local exploit development against a specific libc version
- CTF pwn workflows that need a matching `libc` and dynamic loader

## What Is Included

The repository stores one archive per glibc version:

- `2.19.tar.gz` ... `2.38.tar.gz`

Each archive contains a version directory with prebuilt runtime files and source code. The expected layout is:

```text
<version>/
  amd64/
    lib/
  i686/
    lib/
  source/
```

At minimum, the runtime libraries include the versioned loader and libc, for example:

- `/glibc/2.23/amd64/lib/libc-2.23.so`
- `/glibc/2.23/amd64/lib/ld-2.23.so`

## Repository Files

- `setup.sh`: extracts all packaged glibc versions into `/glibc`
- `patch.sh`: compiles a test program and patches it to use a selected glibc/loader
- `patch.py`: patches executables in the current directory to use a selected glibc/loader

## Prerequisites

Typical dependencies:

- `bash`
- `git-lfs`
- `tar`
- `gcc`
- `patchelf`
- `gdb`
- `sudo`

For `i686` targets you also need 32-bit build support, typically multilib packages such as:

- Debian/Ubuntu: `gcc-multilib`
- Arch: `lib32-glibc` and multilib toolchain support

## Installation

Extract all packaged versions into `/glibc`:

```bash
git lfs install
chmod +x setup.sh
./setup.sh
```

What `setup.sh` does:

1. recreates `/glibc`
2. copies all `*.tar.gz` archives there
3. extracts every archive under `/glibc`
4. removes the copied archives from `/glibc`

After setup, you should have paths like:

```text
/glibc/2.19/amd64/lib/
/glibc/2.19/i686/lib/
/glibc/2.19/source/
...
/glibc/2.38/amd64/lib/
/glibc/2.38/i686/lib/
/glibc/2.38/source/
```

## Usage

### 1. Patch a Single Test Binary

Edit the variables at the top of `patch.sh`:

```bash
FILE_NAME=test
GLIBC_VERSION=2.23
ARCH=amd64
```

Then run:

```bash
chmod +x patch.sh
./patch.sh
```

This script:

1. builds `${FILE_NAME}.c`
2. copies `libc-<version>.so` and `ld-<version>.so` from `/glibc`
3. patches the compiled binary with `patchelf`

For `amd64`, it uses normal `gcc`. For `i686`, it builds with `gcc -m32`.

### 2. Patch All Binaries in a Directory

`patch.py` is useful when you already have challenge binaries and want to repoint them to a specific libc:

```bash
python3 patch.py
```

It currently:

- uses a hardcoded glibc version
- copies the selected `libc` and `ld` from `/glibc/<version>/amd64/lib/`
- patches files in the current directory whose names do not contain `.`

If you want to use another version, update the `version` variable inside `patch.py`.

## Debugging with GDB

A common flow is:

```bash
./setup.sh
cd /path/to/challenge
cp /path/to/debug_glibc/patch.sh .
# edit FILE_NAME / GLIBC_VERSION / ARCH
./patch.sh
gdb ./test
```

Because the packaged glibc includes debug symbols and source, `gdb` can step into libc internals using the matching source tree under `/glibc/<version>/source/`.

## Notes

- `setup.sh` deletes and recreates `/glibc`, so do not store unrelated files there.
- `patch.sh` and `patch.py` copy versioned `libc` and `ld` into the working directory.
- `patch.py` currently patches only files without a `.` in the filename.
- Running the setup and copy steps requires privileges because the target location is `/glibc`.

## Suggested Improvements

If you want to extend this project later, the most useful follow-up changes would be:

- make `patch.sh` accept CLI arguments instead of hardcoded variables
- make `patch.py` support both `amd64` and `i686`
- add checksum metadata for the packaged archives
- add a helper script for launching `gdb` with the right `solib-search-path`

## Reference

The project is firstly cloned from [gitcode](git@gitcode.net:qq_45323960/debug_glibc.git). but the original repository has been removed.

## License

This repository uses a mixed-license layout.

The repository-authored helper files are licensed under MIT:

- `README.md`
- `.gitignore`
- `setup.sh`
- `patch.sh`
- `patch.py`

See [LICENSE-MIT](LICENSE-MIT) for the MIT text.

The bundled glibc archives, and anything extracted from them, are not relicensed under MIT by this repository. They remain under the upstream glibc licensing terms and any additional third-party licenses shipped inside each archive.

See [LICENSES.md](LICENSES.md) for the licensing breakdown.
