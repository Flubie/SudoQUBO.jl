# Getting Started

SudoQUBO.jl represents a 9×9 Sudoku puzzle as a quadratic unconstrained
binary optimization (QUBO) problem. This guide shows how to build a QUBO
from a Sudoku puzzle and evaluate the energy of a candidate solution.

## Installation

You will need Git, Julia 1.11 or later, and access to the GitHub repository.

Clone the repository and start Julia from the project directory:

```sh
git clone https://github.com/Flubie/SudoQUBO.jl.git
cd SudoQUBO.jl
julia --project=.
```

In the Julia REPL, install the project dependencies and load the package:

```julia
using Pkg
Pkg.instantiate()
using SudoQUBO
```