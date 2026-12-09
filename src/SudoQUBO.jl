module SudoQUBO

using Revise # I am just testing things
using CSV: CSV
using JuMP # TODO limit what you use from this package
using QUBO
using ToQUBO
using QUBOTools
using SparseArrays # TODO limit what you use from this package

include("puzzles.jl") # IO, conversion and utility methods for working on sudoku-grids
include("qubo.jl")
include("energy.jl")

# TODO export everything defined in puzzles.jl that may be needed here
#export readLineFrom, readAllFrom # and more
# TODO same goes for the other two
# at the end we have like an interactive shell, with pre-defined functions

# defined in qubo.jl
export SudokuQUBO, initFrom, energy, usedVars #, puzzle, answer, toGrid

end
