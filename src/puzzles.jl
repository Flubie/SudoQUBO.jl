"""
    readLineFrom(filepath,n::Integer)
reads the n-th line (1-based, but +1 is added to n because the header is not counted as a line)
and returns the puzzle,answer entry
may return an empty tuple if n is too high
"""
function readLineFrom(filepath,n::Integer)
	# I am just gonna implement this one, this is nothing
	file = File(filepath;skipto=n+1,limit=1,types=String)
	return length(file) == 1 ? (String(file[1].question), String(file[1].answer)) : () # return puzzle,answer
end
"""
    readAllFrom(filepath,maxlines::Integer,n=1)
returns a vector of this format [(name,question,answer,rating)]
maxlines limits the amount of lines read
n lets you skip some lines (still 1-based, header does not count)
may return an empty list if n is too high
"""
function readAllFrom(filepath,maxlines::Integer,n=1) #start at n, go to limit
	file = File(filepath;skipto=n+1,limit=maxlines,types=String)
	return [(n,q,a,r) for (n,q,a,r) in file]
end
"""
    convertToGrid(line::AbstractString)
returns a 9x9-matrix representing the given 81-symbol string
all '.' become the number 0
"""
function convertToGrid(line::AbstractString)
	matrix = parse.(Int, collect(replace(line, "." => "0")))
	grid = reshape(matrix, 9, 9)'
	return grid
end
"""
    convertToString(grid::AbstractMatrix{<:Integer})
takes the same 9x9-matrix and generates the 81-symbol string from it again
"""
function convertToString(grid::AbstractMatrix{<:Integer})
	return join(vec(replace.(string.(grid'), '0' => '.')))
end
"""
    printPretty(grid::AbstractMatrix{<:Integer})
constructs a formatted string of the sudoku grid for the console in a human readable way
"""
function printPretty(grid::AbstractMatrix{<:Integer})
	s = ""
	for r in 1:9, c in 1:9
		if r == 1 && c == 1
			# then we do nothing
		elseif rem(9*(r-1)+c-1,27) == 0 # this right here is the proof why indeces should not be 1-based
			s = s * '\n' * ("-"^(7) * "|" * "-"^(7) * "|" * "-"^(7)) * '\n'
		elseif rem(9*(r-1)+c-1,9) == 0
			s = s * "\n"
		elseif rem(9*(r-1)+c-1,3) == 0
			s = s * " |"
		end
		s = s * (grid[r,c] == 0 ? " ." : " " * string(grid[r,c]))
	end
	return s
end
"""
	boxIndeces(b::Integer)
returns a list of all indeces from a box of the grid (1-9)
"""
function boxIndeces(b::Integer)
	box_indices = []
	if b == 1
		append!(box_indices, [1,2,3,10,11,12,19,20,21])
	elseif b == 2
		append!(box_indices, [4,5,6,13,14,15,22,23,24])
	elseif b == 3
		append!(box_indices, [7,8,9,16,17,18,25,26,27])
	elseif b == 4
		append!(box_indices, [28,29,30,37,38,39,46,47,48])
	elseif b == 5
		append!(box_indices, [31,32,33,40,41,42,49,50,51])
	elseif b == 6
		append!(box_indices, [34,35,36,43,44,45,52,53,54])
	elseif b == 7
		append!(box_indices, [55,56,57,64,65,66,73,74,75])
	elseif b == 8
		append!(box_indices, [58,59,60,67,68,69,76,77,78])
	elseif b == 9
		append!(box_indices, [61,62,63,70,71,72,79,80,81])
	else error("No valid box")
	end
	return box_indices
end
"""
    isSolution(grid::AbstractMatrix{<:Integer})
checks every sudoku rule and throws an error if something breaks
"""
function isSolution(grid::AbstractMatrix{<:Integer})
	# check format
	size(grid) == (9,9) || throw(ArgumentError("grid is incorrectly formatted: (9,9) != $(size(grid))"))
	# check content
	all(v -> 1 <= v <= 9, grid) || throw(ArgumentError("grid contains numbers out of range for sudoku (isSolution() does not accept boards with 0 in them, it should be a solution)"))
	# check hints
	used_row = falses(9,9)
	used_column = falses(9,9)
	used_block = falses(9,9)
	for r in 1:9, c in 1:9
		# if used_row[r,d] || used_column[c,d] || used_block[b,d] -> two hints in the same row/column/block -> throw error
		if used_row[r,grid[r,c]] || used_column[c,grid[r,c]] || used_block[block_index(r,c),grid[r,c]]
			used_row[r,grid[r,c]] && throw(ArgumentError("two hints in the same row[$r,$(grid[r,c])]"))
			used_column[c,grid[r,c]] && throw(ArgumentError("two hints in the same column[$c,$(grid[r,c])]"))
			throw(ArgumentError("two hints in the same block[$(block_index(r,c)),$(grid[r,c])]"))
		end
		used_row[r,grid[r,c]] = used_column[c,grid[r,c]] = used_block[block_index(r,c),grid[r,c]] = true
	end
	# if all true, then it should be valid
	return true
end
"""
	isSameSolution(puzzle::AbstractMatrix{<:Integer},answer::AbstractMatrix{<:Integer})
checks whether a given result matches the answer
"""
function isSameSolution(puzzle::AbstractMatrix{<:Integer},answer::AbstractMatrix{<:Integer})
	return puzzle == answer
end
