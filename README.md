# SudoQUBO
## THE MESS I MADE
- I wrote in the template user="Flubie" and authors="Flubie sstefff iviannaa"
  this can be edited at any point (it's just a template after all)
- I already added ~some~ more dependencies:
  Revise,CSV,JuMP,QUBO,ToQUBO,QUBOTools,SparseArrays
  and for the test environment
  JuMP,Random
  We can add more at any point, but I didn't want to install 10 packages just for us to use like 4 of them
## OPEN POINTS / TASKS
- src/SudoQUBO.jl is empty and calls other files to get its methods (maybe a good way to split up the task?)
- fill src/puzzles.jl with IO methods and other useful things for working on sudoku-grids\
  some proposals (but feel free to change everything you don't like or don't need)
- (1.) ``printPretty(grid::AbstractMatrix{<:Integer})``\
     maybe the method needs an IO object to be passed with it, to be more flexable\
     maybe define io=stdout as a default value\
     maybe you want the grid as a String and not a matrix?\
     change it as you like
- (2.) ``isSolution(grid::AbstractMatrix{<:Integer})`` returns true or false, depending if it is a valid solution\
     maybe you do not want to work on matrix and rather want to work on strings?\
     maybe this method is not needed, but maybe it's a nice-to-have?
- Flubie: the basic run down:\
  ```
  > julia --project
  julia> using SudoQUBO
  julia> q = initFrom(<input-puzzle-in-matrix-form>)
  julia> energy(q,<input-answer-in-matrix-form>)
  ```
- add testcases in test/runtests.jl
- (3.) load from "test.csv" some grids and print their 'puzzle' and their 'answer' with the ``printPretty()`` method\
     either we ship test.csv with the project or some of its lines get hard coded into our project
- (4.) use some correct grids (with the test.csv-file) and calculate their energy, it should always return 0\
- (5.) add a "Getting Started"-guide for us to use on the big day (and because the task says so)
- (6.) also provide minimal documentation while you're at it -> what does the package do? show a basic rundown (orientate yourself at the example-rundown of qubo.jl)

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://Flubie.github.io/SudoQUBO.jl/stable/)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://Flubie.github.io/SudoQUBO.jl/dev/)
[![Build Status](https://github.com/Flubie/SudoQUBO.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/Flubie/SudoQUBO.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/Flubie/SudoQUBO.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/Flubie/SudoQUBO.jl)
