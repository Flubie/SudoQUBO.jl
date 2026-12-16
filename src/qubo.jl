# TODO can be removed later
const puzzle = ".9...12...3..284.6.6.....8..7....14..2..5.7....3.....2.1.9........7.5....872.6..4" # "5984612.3731528496264397.81879632145426159738153..4962615943827342785619987216354"
const answer = "598461273731528496264397581879632145426159738153874962615943827342785619987216354"
"""
    SudokuQUBO
an object that holds
...the puzzle it was inited with
...the sparse matrix Q and offset based on that puzzle
...a dictionary of all vars created for that puzzle
...a vector holding the order of the created vars (and just so happens to translate the vars into indeces for the matrix Q, what a coincidence)
"""
struct SudokuQUBO
	puzzle::Matrix{Int}
	Q::SparseMatrixCSC{Float64,Int}
	offset::Float64
	x::Dict{Tuple{Int,Int,Int},Int} # x[row,column,digit] => index
	id::Vector{Tuple{Int,Int,Int}} # id[index] => (row,column,digit)
end

function toGrid(s::AbstractString)
	grid = zeros(Int,9,9)
	for (i,char) in enumerate(s)
		row, column = divrem(i-1,9) .+ 1
		if char == '.'
			grid[row,column] = 0
		else # this works as long as char is between '1' and '9'
			grid[row,column] = char - '0'
		end
	end
	return grid
end
block_index(r::Integer,c::Integer) = 3*div(r-1,3)+div(c-1,3)+1 # maps a (r,c)-pair to a number from 1 to 9
block_tuple(b::Integer) = [(3*div(b-1,3)+i,3*rem(b-1,3)+j) for i in 1:3 for j in 1:3] # maps a number from 1 to 9 to a list of (r,c)-pairs
"""
    initFrom(grid::AbstractMatrix{<:Integer},penalty=1.0)
constructs the minimal amount of binary variables (at least in this uniary-representation) and constraints using penalty as penalty
and returns a SudokuQUBO object holding the puzzle, the QUBO matrix, the offset, the used vars as Dict{} and as Vector{}
throws an error if format mismatchs, illegal numbers were used, two hints collide and warns you if rules directly make solving the sudoku impossible
"""
function initFrom(grid::AbstractMatrix{<:Integer},penalty=1.0)
	# check format
	size(grid) == (9,9) || throw(ArgumentError("grid is incorrectly formatted: (9,9) != $(size(grid))"))
	# check content
	all(v -> 0 <= v <= 9, grid) || throw(ArgumentError("grid contains numbers out of range for sudoku"))
	# processing hints
	used_row = falses(9,9)
	used_column = falses(9,9)
	used_block = falses(9,9)
	for r in 1:9, c in 1:9
		if grid[r,c] != 0
			# if used_row[r,d] || used_column[c,d] || used_block[b,d] -> two hints in the same row/column/block -> throw error
			if used_row[r,grid[r,c]] || used_column[c,grid[r,c]] || used_block[block_index(r,c),grid[r,c]]
				used_row[r,grid[r,c]] && throw(ArgumentError("two hints in the same row[$r,$(grid[r,c])]"))
				used_column[c,grid[r,c]] && throw(ArgumentError("two hints in the same column[$c,$(grid[r,c])]"))
				throw(ArgumentError("two hints in the same block[$(block_index(r,c)),$(grid[r,c])]"))
			end
			used_row[r,grid[r,c]] = used_column[c,grid[r,c]] = used_block[block_index(r,c),grid[r,c]] = true
		end
	end
	
	@info "hints processed"
	
	# creating all vars
	x = Dict{Tuple{Int,Int,Int},Int}()
	id = Tuple{Int,Int,Int}[]
	for r in 1:9, c in 1:9
		if grid[r,c] == 0
			for d in 1:9
				if !used_row[r,d] && !used_column[c,d] && !used_block[block_index(r,c),d]
					push!(id,(r,c,d))
					x[(r,c,d)] = length(id)
				end
			end
		end
	end
	
	# Q[i,j] = v <---> Q = sparse(I,J,V)
	I = Int[]
	J = Int[]
	V = Float64[]
	off = 0.0
	# helper function
	function addRule(rule)
		for (i,a) in enumerate(rule)
			# diagonal entries (aka linear entries)
			push!(I,a)
			push!(J,a)
			push!(V,-penalty)
			# non-diagonal entries (aka quadratic)
			for b in rule[i+1:end]
				push!(I,a)
				push!(J,b)
				push!(V,2*penalty)
			end
		end
		off += penalty
	end
	@info "all vars created"
	
	## constraints
	# one digit per cell
	for r in 1:9, c in 1:9
		grid[r,c] != 0 && continue
		rule = [x[(r,c,d)] for d in 1:9 if haskey(x,(r,c,d))]
		addRule(rule)
		isempty(rule) && @warn "impossible cell[$r,$c] detected: energy can never reach 0"
	end
	for d in 1:9, i in 1:9
		# one digit per row
		if !used_row[i,d]
			rule = [x[(i,c,d)] for c in 1:9 if haskey(x,(i,c,d))]
			addRule(rule)
			isempty(rule) && @warn "impossible row[$i,$d] detected: energy can never reach 0"
		end
		# one digit per column
		if !used_column[i,d]
			rule = [x[(r,i,d)] for r in 1:9 if haskey(x,(r,i,d))]
			addRule(rule)
			isempty(rule) && @warn "impossible column[$i,$d] detected: energy can never reach 0"
		end
		# one digit per block
		if !used_block[i,d]
			rule = [x[(r,c,d)] for (r,c) in block_tuple(i) if haskey(x,(r,c,d))]
			addRule(rule)
			isempty(rule) && @warn "impossible block[$i,$d] detected: energy can never reach 0"
		end
	end
	
	@info "all rules applied"
	
	return SudokuQUBO(grid,sparse(I,J,V,length(id),length(id)),off,x,id)
end
initFrom(s::AbstractString) = initFrom(convertToGrid(s))
"""
    energy(model,x::Vector{Int})
extracts the energy function from the matrix and calculates the energy using the binary vector x
"""
energy(q::SudokuQUBO,x::AbstractVector{Int}) = x'*q.Q*x + q.offset
"""
    energy(q::SudokuQUBO,grid::AbstractMatrix{Int})
instead of figuring out which value in the vector represents what
you can simply give me a board and I will read from it and put everything needed into a vector
throws an error if the supplied grid contradicts q.puzzle
"""
function energy(q::SudokuQUBO,grid::AbstractMatrix{Int})
	# - check that user didn't swap the sudoku-grid while we weren't looking
	all([q.puzzle[r,c] == grid[r,c] for r in 1:9, c in 1:9 if q.puzzle[r,c] != 0]) || throw(ArgumentError("grid contradicts q.puzzle"))
	return energy(q,sparsevec([i for (i,(r,c,d)) in enumerate(q.id) if grid[r,c] == d],1,length(q.id)))
end
energy(q::SudokuQUBO,s::AbstractString) = energy(q,convertToGrid(s))
# dense-array:
#energy(q,[grid[r,c] == d ? 1 : 0 for (r,c,d) in q.id])
"""
    usedVars(q::SudokuQUBO)
returns all 3-tuples (row,column,digit) of q, but in order of initialization as a Vector
meaning the binary vector can be directly computed from it
"""
usedVars(q::SudokuQUBO) = q.id
