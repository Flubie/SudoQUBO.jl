"""
fill src/qubo.jl with an complex object that is inited by a given sudoku_grid and then holds all necessary binary vars and rules
something of the nature of ``E(x) = x' * Q * x + const``
there should not be a single binary variable, which we know the value of
aka 'hints' remove ALL binary vars from that cell, but also
remove all binary vars in that row/column/block, do not set them to 0 by adding a constraint, they must be removed
and all rules should work with that
Everything else, is up to you...
"""
function initFrom(grid::AbstractMatrix{<:Integer})
	return missing
end
