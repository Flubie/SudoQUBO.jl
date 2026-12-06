# SudoQUBO
## THE MESS I MADE
- I wrote in the template user="Flubie" and authors="Flubie sstefff iviannaa"
  this can be edited at any point (it's just a template after all)
- I already added some dependencies:
  CSV,JuMP,QUBO,SparseArrays
  and for the test environment
  JuMP,Random
  We can add more at any point, but I didn't want to install 10 packages just for us to use like 4 of them
## OPEN POINTS / TASKS
- src/SudoQUBO.jl is empty and calls other files to get its methods (maybe a good way to split up the task?)
- fill src/puzzles.jl with IO methods and other useful things for working on sudoku-grids\
  some proposals (but feel free to change everything you don't like or don't need)
- (1.) ``readLineFrom(filepath,n::Integer)``\
     returns the String puzzle,answer from a single line inside a file like 'test.csv'\
     already implemented, because it's like one line of code
- (2.) ``readAllFrom(filepath)``\
     return maybe an array of this format [question,answer,rating]\
     maybe add a variable limiting the amount of lines read
- (3.) ``convertToGrid(line::AbstractString)``\
     returns a 9x9-matrix representing the given 81-symbol string\
     all '.' could be the number 0\
     ``convertToString(grid::AbstractMatrix{<:Integer})``\
     takes the same 9x9-matrix and generates the 81-symbol string from it again\
     maybe these methods are not needed if stay with one type, but maybe they are nice-to-have?
- (4.) ``printPretty(grid::AbstractMatrix{<:Integer})``\
     maybe the method needs an IO object to be passed with it, to be more flexable\
     maybe define io=stdout as a default value\
     maybe you want the grid as a String and not a matrix?\
     change it as you like
- (5.) ``boxIndeces(b::Integer)`` returns a list of indeces\
     it may be useful to say "give me a list of all indeces from box 1" instead of having to rely on cheeky math every time
- (6.) ``isSolution(grid::AbstractMatrix{<:Integer})`` returns true or false, depending if it is a valid solution\
     maybe you do not want to work on matrix and rather want to work on strings?\
     maybe this method is not needed, but maybe it's a nice-to-have?
- (7.) ``isSameSolution(puzzle::AbstractMatrix{<:Integer},answer::AbstractMatrix{<:Integer})`` returns true if puzzle and answer are the same\
     maybe not matrices, maybe you prefer strings\
     maybe this is so simple, it is not worth being its own method
- (8.) fill src/qubo.jl with an complex object that is inited by a given sudoku_grid and then holds all necessary binary vars and rules\
  something of the nature of ``E(x) = x' * Q * x + const``\
  there should not be a single binary variable, which we know the value of\
  aka 'hints' remove ALL binary vars from that cell, but also\
  remove all binary vars in that row/column/block, do not set them to 0 by adding a constraint, they must be removed\
  and all rules should be able to work with less vars\
  Everything else, is up to you...
- optional: our qubo.jl-object should be easily translatable into something JuMP understands, aka we can test that the constraints we give actually make a solution possible
- fill src/energy.jl with utility methods for using an qubo.jl-object
- (9.) ``fillQUBOWith(qubo::SudokuQUBO,grid::AbstractMatrix{<:Integer})`` returns the energy of the proposed solution-grid\
     basicly, the grid defines all unset binary vars\
     so you compute ``x' * Q * x + const`` with ``x`` stemming from ``grid`` and ``Q`` and ``const`` stemming from ``qubo``\
     maybe you define a helper method that converts ``grid`` into a vector ``x`` first and then work on this?
- (10.) ``useTheSum(qubo::SudokuQUBO,grid::AbstractMatrix{<:Integer})``\
     optional, but good to show, that everything works correctly\
     again, the grid defines all unset binary vars\
     but you compute ``sum( sum(x_i - 1) )^2`` getting the same result as above, but this method should be slower than the above one
- add testcases in test/runtests.jl
- (11.) load from "test.csv" some grids and print their 'puzzle' and their 'answer' with the ``printPretty()`` method\
     either we ship test.csv with the project or some of its lines get hard coded into our project
- (12.) create some broken grids and calculate their energy, it should return a value higher than 0\
     bonus points if you can specify exactly what this value will be
- (13.) use some correct grids and calculate their energy, it should always return 0\
  proposal: we could abuse runtest.jl for presenting, we let it run and print stuff and then talk about each test and step it did
- (14.) the presentation test would go like this:
     - ``puzzle, answer = readLineFrom(...)`` load a line from file
     - ``printPretty(puzzle)`` print the puzzle
     - ``qubo = initFrom(puzzle)`` init our object
     - ``print(fillQUBOWith(qubo,answer))`` print the computed energy of a correct solution (should be 0)
     - ``answer[1,1] = 0`` set anything to zero, making it an incomplete grid
     - ``print(fillQUBOWith(qubo,answer))`` print the computed energy of a broken grid (should be greater than 0)
- (15.) add a "Getting Started"-guide for us to use on the big day (and because the task says so)
- (16.) also provide minimal documentation while you're at it

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://Flubie.github.io/SudoQUBO.jl/stable/)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://Flubie.github.io/SudoQUBO.jl/dev/)
[![Build Status](https://github.com/Flubie/SudoQUBO.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/Flubie/SudoQUBO.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/Flubie/SudoQUBO.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/Flubie/SudoQUBO.jl)
