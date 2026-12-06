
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
function readAllFrom(filepath)
	return missing
end
"""
OPTIONAL
returns a 9x9-matrix representing the given 81-symbol string
all '.' could be the number 0
"""
function convertToGrid(line::AbstractString)
	return missing
end
"""
OPTIONAL
takes the same 9x9-matrix and generates the 81-symbol string from it again
maybe these methods are not needed if stay with one type, but maybe they are nice-to-have?
"""
function convertToString(grid::AbstractMatrix{<:Integer})
	return missing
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
	return missing
end
"""
OPTIONAL
maybe you do not want to work on matrix and rather want to work on strings?
maybe this method is not needed, but maybe it's a nice-to-have?
"""
function isSolution(grid::AbstractMatrix{<:Integer})
	return missing
end
"""
maybe not matrices, maybe you prefer strings
maybe this is so simple, it is not worth being its own method?
"""
function isSameSolution(puzzle::AbstractMatrix{<:Integer},answer::AbstractMatrix{<:Integer})
	return missing
end
