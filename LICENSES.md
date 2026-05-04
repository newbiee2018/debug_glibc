# Licensing

This repository is a mixed-license distribution.

## Repository-authored helper files

The repository-authored helper files are licensed under the MIT License:

- `README.md`
- `.gitignore`
- `setup.sh`
- `patch.sh`
- `patch.py`

See [LICENSE-MIT](LICENSE-MIT) for the full MIT text.

## Bundled glibc archives and extracted contents

The bundled `2.xx.tar.gz` archives are redistributions of GNU C Library build/source packages. They are not relicensed under MIT by this repository.

They are stored in this repository through Git LFS, but that only changes how Git stores the files. It does not change their upstream license terms.

Those archives, and anything extracted from them, remain subject to the upstream licensing terms provided by glibc and any third-party code included within each release. In practice, check the license files inside each packaged source tree, including files such as:

- `source/COPYING`
- `source/COPYING.LIB`
- `source/LICENSES/`

Examples from the local archives confirm that these upstream license files are present.

## Practical rule

If a file came from the packaged glibc archives, follow the upstream glibc licensing for that file.

If a file was authored in this repository as project glue or documentation, follow the MIT license for that file unless a different notice is stated in that file.
