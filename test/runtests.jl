using SudoQUBO
using Test

@testset "SudoQUBO.jl" begin
    # Write your tests here.
    @testset "qubo.jl" begin # I guess this is how you write testcases
    	# a puzzle from the file
    	puzzle = 
    	[ 0  9  0  0  0  1  2  0  0 ;
          0  3  0  0  2  8  4  0  6 ;
          0  6  0  0  0  0  0  8  0 ;
          0  7  0  0  0  0  1  4  0 ;
          0  2  0  0  5  0  7  0  0 ;
          0  0  3  0  0  0  0  0  2 ;
          0  1  0  9  0  0  0  0  0 ;
          0  0  0  7  0  5  0  0  0 ;
          0  8  7  2  0  6  0  0  4 ]
	
    	answer = 
    	[ 5  9  8  4  6  1  2  7  3 ;
 	  7  3  1  5  2  8  4  9  6 ;
 	  2  6  4  3  9  7  5  8  1 ;
 	  8  7  9  6  3  2  1  4  5 ;
 	  4  2  6  1  5  9  7  3  8 ;
 	  1  5  3  8  7  4  9  6  2 ;
 	  6  1  5  9  4  3  8  2  7 ;
 	  3  4  2  7  8  5  6  1  9 ;
 	  9  8  7  2  1  6  3  5  4 ]
    	wrong_answer = # first digit is swapped
    	[ 1  9  8  4  6  1  2  7  3 ;
 	  7  3  1  5  2  8  4  9  6 ;
 	  2  6  4  3  9  7  5  8  1 ;
 	  8  7  9  6  3  2  1  4  5 ;
 	  4  2  6  1  5  9  7  3  8 ;
 	  1  5  3  8  7  4  9  6  2 ;
 	  6  1  5  9  4  3  8  2  7 ;
 	  3  4  2  7  8  5  6  1  9 ;
 	  9  8  7  2  1  6  3  5  4 ]
    	
    	q = initFrom(puzzle)
    	
    	@test 0.0 == energy(q,answer)
    	
    	@test 0.0 <= energy(q,wrong_answer)
    	
    	# randomized test
    	solution_vector = [answer[r,c] == d ? 1 : 0 for (r,c,d) in q.id]
    	for i in 1:10
    		x = rand([0,1],length(q.id))
    		@test 0.0 <= energy(q,x) # flipping any bits should not result in negative results
    		@test 0.0 < energy(q,x) || x == solution_vector # if energy == 0, then solutions must be equal
    	end
    end
    @testset "one full run-down" begin
	# 422787 lines in sudoku_test.csv
	for (name,question,solution,rating) in readAllFrom(joinpath(@__DIR__,"sudoku_test.csv"),10,rand(1:422777))
		puzzle = convertToGrid(question)
		answer = convertToGrid(solution)
		
		q = initFrom(puzzle)
		
		# test if answer actually gives energy zero
		@test 0.0 == energy(q,answer)
		
		# randomized test
	    	solution_vector = [answer[r,c] == d ? 1 : 0 for (r,c,d) in q.id]
	    	for i in 1:10
	    		x = rand([0,1],length(q.id))
	    		@test 0.0 <= energy(q,x) # flipping any bits should not result in negative results
	    		@test 0.0 < energy(q,x) || x == solution_vector # if energy == 0, then solutions must be equal
	    	end
	end
end
end
