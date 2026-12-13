# Getting Started

SudoQUBO.jl turns a 9×9 Sudoku puzzle into a quadratic unconstrained binary optimization (QUBO) model. It uses the given clues to discard impossible cell–digit combinations and stores the Sudoku rules as penalties in a sparse matrix. You can inspect the resulting model and evaluate the penalty, called the *energy*, of a candidate solution.

This walkthrough uses the example puzzle and reference solution from `src/qubo.jl`. Everything you need for the example is included below.

## 1. Set up the project

You need Git, Julia 1.11 or later, and access to the repository. Open a terminal in the folder where you want to keep the project and run:

```sh
git clone https://github.com/Flubie/SudoQUBO.jl.git
cd SudoQUBO.jl
julia --project=.
```

If you already have the project files, run `julia --project=.` from the folder containing `Project.toml`. At the `julia>` prompt, install the dependencies:

```julia
using Pkg
Pkg.instantiate()
```

Wait for the prompt to return, then run each Julia block below in the same session.

## 2. Load an example puzzle

The example represents the puzzle as an 81-character string in row order. A dot marks an empty cell. `convertToGrid` turns the string into a 9×9 grid and represents empty cells as `0`.

```@example sudoku
using SudoQUBO

puzzle_text = ".9...12...3..284.6.6.....8..7....14..2..5.7....3.....2.1.9........7.5....872.6..4"
answer_text = "598461273731528496264397581879632145426159738153874962615943827342785619987216354"

puzzle_grid = convertToGrid(puzzle_text)
answer_grid = convertToGrid(answer_text)
puzzle_grid
```

## 3. Build and inspect the QUBO

`initFrom` takes the puzzle grid and returns a `SudokuQUBO`. Its sparse matrix `q.Q` and constant offset `q.offset` define the energy. `usedVars(q)` lists the remaining `(row, column, digit)` choices in matrix order.

```@example sudoku
q = initFrom(puzzle_grid);
size(q.Q), length(usedVars(q))
```

For this puzzle, the clues reduce the model to **199 binary variables**, so `q.Q` is a `199 × 199` matrix.

## 4. Evaluate a candidate solution

Pass the reference grid to `energy`. You should see `0.0` because the reference solution satisfies the encoded Sudoku rules.

```@example sudoku
energy(q, answer_grid)
```

Now clear the top-left cell, which was empty in the original puzzle. The incomplete grid has energy `4.0`.

```@example sudoku
incomplete_grid = Matrix(answer_grid)
incomplete_grid[1, 1] = 0
energy(q, incomplete_grid)
```

## Optional: Load a puzzle from CSV

The package can also read a puzzle and its reference solution from the [Sudoku-Extreme test split](https://huggingface.co/datasets/sapientinc/sudoku-extreme/blob/main/test.csv). If your checkout does not already contain `test/sudoku_test.csv`, download `test.csv` and save it under that path. From the project root, run the following in the same Julia session. The argument `1` selects the first data row after the header.

```julia
csv_path = joinpath("test", "sudoku_test.csv")
question, solution = readLineFrom(csv_path, 1)
csv_model = initFrom(convertToGrid(question));
energy(csv_model, convertToGrid(solution))
```
