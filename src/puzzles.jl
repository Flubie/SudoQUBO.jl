
"""
reads the n-th line (1-based, but I add +1 because I do not count the header as a line)
and returns the puzzle,answer entry
"""
function readLineFrom(filepath,n::Integer)
	# I am just gonna implement this one, this is nothing
	file = CSV.File(filepath;skipto=n+1,limit=1,types=String)
	return String(file[1].question), String(file[1].answer) # return puzzle,answer
end
"""
return maybe an array of this format [question,answer,rating]
maybe add a variable limiting the amount of lines read
"""
function readAllFrom(filepath,n::Integer,limit::Integer) #start at n, go to limit
	file = CSV.read(filepath)
	l = lenght(file)
	result = []
	for x in n+1:limit #start at n+1 because do not count header
		if x+limit<=l
			result.add[x.question, x.answer, x.rating]
		end
	end
	#return [[x.question, x.answer, x.rating] for x in file]
	return result
end
"""
OPTIONAL
returns a 9x9-matrix representing the given 81-symbol string
all '.' could be the number 0
"""
function convertToGrid(line::AbstractString)
	matrix = parse.(Int, collect(replace(line, "." => "0")))
	grid = reshape(matrix, 9, 9)'
	return grid
end
"""
OPTIONAL
takes the same 9x9-matrix and generates the 81-symbol string from it again
maybe these methods are not needed if stay with one type, but maybe they are nice-to-have?
"""
function convertToString(grid::AbstractMatrix{<:Integer})
	line = ""
	for row in eachrow(grid)
		line += row
	end
	l = split(replace(line, ";" => ""))
	symbol_string = replace(l, "0" => ".")
	return symbol_string
end
"""
maybe the method needs an IO object to be passed with it, to be more flexable
maybe define io=stdout as a default value
maybe you want the grid as a String and not a matrix?
change it as you like
"""
function printPretty(grid::AbstractMatrix{<:Integer})
	return missing
end
"""
it may be useful to say 'give me a list of all indeces from box 1' instead of having to rely on cheeky math every time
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
		if grid[r,c] != 0
			(used_row[r,d] || used_column[c,d] || used_block[b,d]) && throw(ArgumentError("two hints in the same $(used_row[r,d] ? "row" : "")$(used_column[r,d] ? "column" : "")$(used_block[r,d] ? "block" : "")"))
			used_row[r,grid[r,c]] = used_column[c,grid[r,c]] = used_block[block_index(r,c),grid[r,c]] = true
		end
	end
	# if all true, then it should be valid
	return true
end
"""
maybe not matrices, maybe you prefer strings
maybe this is so simple, it is not worth being its own method?
"""
function isSameSolution(puzzle::AbstractMatrix{<:Integer},answer::AbstractMatrix{<:Integer})
	return puzzle == answer
end
