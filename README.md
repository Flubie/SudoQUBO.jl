# SudoQUBO.jl


SudoQUBO.jl models Sudoku as a quadratic unconstrained binary optimization (QUBO) problem. It can build a QUBO model from a puzzle and compute the energy of a proposed solution.

## Getting Started

To build the guide, follow the steps below. 

### Installation

You will need Git, Julia 1.11 or later, and access to the GitHub repository.

Clone the repository:

```sh
git clone https://github.com/Flubie/SudoQUBO.jl.git
cd SudoQUBO.jl
```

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
   add Documenter Revise
   instantiate
   ```


3. Press **Backspace** on an empty `pkg>` prompt to return to `julia>`. Build the documentation.

   ```julia
   include("docs/make.jl")
   ```

4. After the build finishes, open the generated HTML in your browser. Run this in PowerShell from the repository root. (You can also Exit `julia>` with `exit()`)

   **Windows (PowerShell)**

   ```powershell
   py -3 -m http.server 8000 --bind 127.0.0.1 --directory docs/build
   ```


For MacOS start Julia and run the following:

   **macOS (Terminal)**

   ```julia
   import Pkg
   Pkg.activate(; temp=true)
   Pkg.add("LiveServer")
   using LiveServer
   serve(dir="docs/build", host="127.0.0.1", port=8000)
   ```

   Keep the terminal open, then visit [the local documentation](http://127.0.0.1:8000/) and select **Getting Started**. Press **Ctrl+C** in the terminal to stop the server.

   Select **Getting Started** in the documentation navigation.







[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://Flubie.github.io/SudoQUBO.jl/stable/)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://Flubie.github.io/SudoQUBO.jl/dev/)
[![Build Status](https://github.com/Flubie/SudoQUBO.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/Flubie/SudoQUBO.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/Flubie/SudoQUBO.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/Flubie/SudoQUBO.jl)