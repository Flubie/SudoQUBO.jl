# Getting Started

In this walkthrough, you'll load a Sudoku puzzle, inspect the QUBO model created from its clues, and see how the energy changes when you remove a digit from a valid solution. The example uses the puzzle and reference solution from `src/qubo.jl`.

## 1. Load an example puzzle

The example represents the puzzle as an 81-character string in row order. A dot marks an empty cell. `convertToGrid` turns the string into a 9×9 grid and represents empty cells as `0`.

```@example sudoku
using SudoQUBO

puzzle_text = ".9...12...3..284.6.6.....8..7....14..2..5.7....3.....2.1.9........7.5....872.6..4"
answer_text = "598461273731528496264397581879632145426159738153874962615943827342785619987216354"

puzzle_grid = convertToGrid(puzzle_text)
answer_grid = convertToGrid(answer_text)
puzzle_grid
```

## 2. Build and inspect the QUBO

`initFrom` takes the puzzle grid and returns a `SudokuQUBO`. Its sparse matrix `q.Q` and constant offset `q.offset` define the energy. `usedVars(q)` lists the remaining `(row, column, digit)` choices in matrix order.

```@example sudoku
q = initFrom(puzzle_grid);
size(q.Q), length(usedVars(q))
```

For this puzzle, the clues reduce the model to **199 binary variables**, so `q.Q` is a `199 × 199` matrix.

## 3. Evaluate a candidate solution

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

## Load a puzzle from CSV

The package can also read a puzzle and its reference solution from the [Sudoku-Extreme test split](https://huggingface.co/datasets/sapientinc/sudoku-extreme/blob/main/test.csv). With `SudoQUBO` loaded, run the following from the repository root. The argument `1` selects the first data row after the header.

```julia
csv_path = joinpath("test", "sudoku_test.csv")
question, solution = readLineFrom(csv_path, 1)
csv_model = initFrom(convertToGrid(question));
energy(csv_model, convertToGrid(solution))
```


## Run the tests

1. Open PowerShell in the repository root, the folder that contains `Project.toml`. Check that the test dataset is in place.

   ```powershell
   Test-Path .\test\sudoku_test.csv
   ```

   If this returns `False`, download the full `test.csv` from the Sudoku-Extreme test split linked above and save it as `test/sudoku_test.csv`. The test suite samples rows across the dataset.

2. Start Julia from the repository root with the package project active.

   ```powershell
   julia --project=.
   ```

3. Run these commands at the `julia>` prompt.

   ```julia
   using Pkg
   Pkg.instantiate()
   Pkg.test()
   ```

   `Pkg.test()` runs `test/runtests.jl` and prints a summary. A successful run ends with `Testing SudoQUBO tests passed`.
