# TODO can be removed later
const puzzle = ".9...12...3..284.6.6.....8..7....14..2..5.7....3.....2.1.9........7.5....872.6..4" # "5984612.3731528496264397.81879632145426159738153..4962615943827342785619987216354"
const answer = "598461273731528496264397581879632145426159738153874962615943827342785619987216354"
"""
    SudokuQUBO
an object that holds
...the puzzle it was inited with
...the model it created based on that puzzle
...a dictionary of all vars created for that puzzle
"""
struct SudokuQUBO
	puzzle::Matrix{Int}
	model::Model
	x::Dict{Tuple{Int,Int,Int},VariableRef} # x[row,column,digit]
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
    initFrom(grid::AbstractMatrix{<:Integer})
constructs the minimal amount of binary variables (at least in this uniary-representation) and constraints
and returns a QUBO model
"""
function initFrom(grid::AbstractMatrix{<:Integer})
	# - I do not check if the grid is valid
	# size(grid) == (9,9)
	# all(v -> 0 <= v <= 9, grid)
	# - I do not check if the hints are valid
	@info "on the first execution per session julia does a lot of compiling, this will take a bit..."
	
	# processing hints
	used_row = falses(9,9)
	used_column = falses(9,9)
	used_block = falses(9,9)
	for r in 1:9, c in 1:9
		if grid[r,c] != 0
			# if used_row[r,d] || used_column[c,d] || used_block[b,d] -> two hints in the same row/column/block
			used_row[r,grid[r,c]] = used_column[c,grid[r,c]] = used_block[block_index(r,c),grid[r,c]] = true
		end
	end
	
	@info "hints processed"
	
	# creating all vars
	model = Model(() -> ToQUBO.Optimizer()) # Model() # ExactSampler.Optimizer # PySA.Optimizer
	x = Dict{Tuple{Int,Int,Int},VariableRef}()
	for r in 1:9, c in 1:9
		if grid[r,c] == 0
			for d in 1:9
				if !used_row[r,d] && !used_column[c,d] && !used_block[block_index(r,c),d]
					x[(r,c,d)] = @variable(model,binary=true,base_name="x_$(r)_$(c)_$(d)")
					#@info x[(r,c,d)]
				end
			end
		end
	end
	
	@info "all vars created"
	
	## constraints
	# one digit per cell
	for r in 1:9, c in 1:9
		rule = [x[(r,c,d)] for d in 1:9 if haskey(x,(r,c,d))]
		if !isempty(rule)
			@constraint(model,sum(rule) == 1) # x[(r,c,d)] for d in 1:9 if x[(r,c,d)]
		end
	end
	for d in 1:9, i in 1:9
		# one digit per row
		# TODO if used_row[i,d] -> skip ; if empty then there is something wrong
		rule = [x[(i,c,d)] for c in 1:9 if haskey(x,(i,c,d))]
		if !isempty(rule) # !used_row[i,d] &&
			@constraint(model,sum(rule) == 1)
		end
		# one digit per column
		# TODO if used_column[i,d] -> skip ; if empty then there is something wrong
		rule = [x[(r,i,d)] for r in 1:9 if haskey(x,(r,i,d))]
		if !isempty(rule)
			@constraint(model,sum(rule) == 1)
		end
		# one digit per block
		# TODO if used_block[i,d] -> skip ; if empty then there is something wrong
		rule = [x[(r,c,d)] for (r,c) in block_tuple(i) if haskey(x,(r,c,d))]
		if !isempty(rule)
			@constraint(model,sum(rule) == 1)
		end
	end
	
	@info "all rules applied"
	
	@objective(model,Min,0)
	
	@info "starting optimization..."
	optimize!(model)
	
	return SudokuQUBO(grid,model,x)
end
"""
    energy(model,x::Vector{Int})
extracts the energy function from the model and calculates the energy using the binary vector x
"""
function energy(model,x::Vector{Int})
	# - I do not check x for correct size or if it's binary
	m = QUBOTools.backend(model)
	n, lin, quad, scale, off = ToQUBO.qubo(m,:dense) # TODO I do not know what scale is
	return x'*lin + x'*quad*x + off
end
"""
    energy(q::SudokuQUBO,grid::AbstractMatrix{Int})
instead of figuring out which value in the vector represents what
you can simply give me a board and I will read from it and put everything needed into a vector
"""
energy(q::SudokuQUBO,grid::AbstractMatrix{Int}) = energy(q.model,[grid[r,c] == d ? 1 : 0 for d in 1:9, c in 1:9, r in 1:9 if haskey(q.x,(r,c,d))])
# editors note:
# If you think, that this for-loop is way to complicated and could be reduced to something like "for ((r,c,d),_) in q.x"
# You'd be absolutly right!
# But: the for-loop must be EXACTLY EQUAL to the one where we created @variable
# we need to iterate over each element in the same order as we provided the vars to the model
# And if you think, that it would've been simpler to add a list for the order in which we added the vars
# then you'd be right again!
# ...but you would use more memory, would you not? (just use an extra list next time...)
"""
    usedVars(q::SudokuQUBO)
returns all 3-tuples (row,column,digit) of q.x, but in order of initialization as a Vector
meaning the binary vector can be directly computed from it
"""
function usedVars(q::SudokuQUBO)
	return [(r,c,d) for d in 1:9, c in 1:9, r in 1:9 if haskey(q.x,(r,c,d))]
end
