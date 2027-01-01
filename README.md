# QuasarDB

[![CI](https://github.com/EldarSalmanow/QuasarDB/actions/workflows/ci.yml/badge.svg?branch=main&event=push)](https://github.com/EldarSalmanow/QuasarDB/actions/workflows/ci.yml?query=branch%3Amain+event%3Apush)
[![C++20](https://img.shields.io/badge/C%2B%2B-20-00599C?logo=cplusplus)](./CMakeLists.txt)
[![Conan 2](https://img.shields.io/badge/Conan-2-6699CB?logo=conan&logoColor=white)](./external/conanfile.txt)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](./LICENSE)

Team course project of DBMS on the course "System Programming" of Moscow Aviation Institute (MAI).

To see more detailed information about project, please refer to [docs/](./docs/).

## Actions

### Build

```bash
make build
```

### Test

```bash
make test
```

### Install

```bash
make install
```

### Check

```bash
make check
```

### Format

```bash
make format
```

## Project Structure

- `apps/client/` - CLI client terminal
- `apps/server/` - Entrypoint server (routing, security, observability)
- `apps/storage/` - Storage node (data, indexes, journal)
- `docs/` - Documentation, tasks and report
- `examples/` - Example usage of client
- `external/` - Dependency manifests
- `libs/core/` - Shared code and network primitives
- `scripts/` - Utility scripts for development and testing
- `tests/` - Integration tests'
