# SudoQUBO.jl

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://Flubie.github.io/SudoQUBO.jl/stable/)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://Flubie.github.io/SudoQUBO.jl/dev/)
[![Build Status](https://github.com/Flubie/SudoQUBO.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/Flubie/SudoQUBO.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/Flubie/SudoQUBO.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/Flubie/SudoQUBO.jl)

SudoQUBO.jl models Sudoku as a quadratic unconstrained binary optimization (QUBO) problem. It can build a QUBO model from a puzzle and compute the energy of a proposed solution.

## Getting Started

Open the [stable documentation](https://Flubie.github.io/SudoQUBO.jl/stable/) or the [development documentation](https://Flubie.github.io/SudoQUBO.jl/dev/) and select **Getting Started** in the navigation. To build the guide from your local checkout, follow the steps below.

### Build the documentation locally

You need Julia available in PowerShell. Run the following from the repository root, the folder that contains `Project.toml` and `docs`.

1. Start Julia from PowerShell.

   ```powershell
   julia --project
   ```

2. Press `]` at the `julia>` prompt to enter package mode. Run each line below at the `pkg>` prompt.

   ```text
   activate docs
   dev .
   add Revise
   instantiate
   ```

   `activate docs` selects the documentation environment. `dev .` adds the local SudoQUBO checkout to that environment, using the repository root as the package path. If Documenter is missing from this environment, run `add Documenter` at the same prompt.

3. Press **Backspace** on an empty `pkg>` prompt to return to `julia>`. Build the documentation.

   ```julia
   include("docs/make.jl")
   ```

4. After the build finishes, open the generated HTML in your browser. Run this in PowerShell from the repository root.

   ```powershell
   Invoke-Item .\docs\build\index.html
   ```

   Select **Getting Started** in the documentation navigation.

### Try the package

Start a fresh `julia --project` session from the repository root. Run the example below at the `julia>` prompt with `sudoku_test.csv` in that folder.

```julia
using Pkg
Pkg.instantiate()

using SudoQUBO
puzzle, answer = loadLineFrom("sudoku_test.csv", 1)
qubo = initFrom(convertToGrid(puzzle))
energy(qubo, convertToGrid(answer))
```
