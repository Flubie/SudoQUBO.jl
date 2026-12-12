module SudoQUBO

using Revise # I am just testing things
using CSV: File
#using JuMP # TODO limit what you use from this package
#using QUBO
#using ToQUBO
#using QUBOTools
using SparseArrays: SparseMatrixCSC, sparse, sparsevec # TODO limit what you use from this package

include("puzzles.jl") # IO, conversion and utility methods for working on sudoku-grids
include("qubo.jl")

# defined in puzzles.jl
export readLineFrom, readAllFrom, convertToGrid, convertToString, printPretty, boxIndeces, isSolution, isSameSolution

# defined in qubo.jl
export SudokuQUBO, initFrom, energy, usedVars #, puzzle, answer, toGrid

# at the end we have like an interactive shell, with pre-defined functions

end
