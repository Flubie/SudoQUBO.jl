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
	@testset "puzzle.jl" begin
        string = "598461273731528496264397581879632145426159738153874962615943827342785619987216354"
        line_to_grid = convertToGrid(string)
		question_3, answer_3 = readLineFrom(joinpath(@__DIR__,"sudoku_test.csv"), 3)
		question3_grid = convertToGrid(question_3)
		answer3_grid = convertToGrid(answer_3)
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
        #test if string is correctly converted to grid
        @test line_to_grid == replace(answer, ";" => "")
		@test line_to_grid == answer
        #test if size of grid is 9x9
        @test size(line_to_grid) == (9,9)
		@test size(question3_grid) == (9,9)
        #test if grid is correctly converted to string 
        @test convertToString(answer) == string
        #test if string length is 81 characters
        string_length = convertToString(answer)
        @test length(string_length) == 81
		@test length(answer_3) == 81
		#test boxIndeces
		box3 = boxIndeces(3)
		@test box3 == [7,8,9,16,17,18,25,26,27] #indices of box 3
		box3_digits = [2,7,3,4,9,6,5,8,1] #values of box 3 of answer-grid
		temp = []
		for r in 1:3, c in 7:9 # get the box in the upper right corner (first 3 rows, last 3 columns)
			push!(temp, answer[r,c]) #get number at indices of box 3
		end
		@test box3_digits == temp
		#test isSameSolution
		@test isSameSolution(question3_grid,answer3_grid) == false
		#@test isSolution(answer)
		#@test isSolution(line3_grid)

    end

	@testset "rules" begin
		rule_ =  #braks every rule
		[ 2  5  1  8  7  4  6  9  3 ;
        6  4  3  9  2  5  1  8  7 ;
        9  7  8  3  0  6  2  4  5 ; #one cell empty
        8  6  7  1  4  9  5  3  2 ;
        5  1  4  6  3  2  9  7  8 ;
        3  9  2  7  5  8  4  1  6 ;
        4  3  6  5  9  7  8  2  1 ;
        7  8  9  2  6  1  3  5  4 ;
    	1  2  5  4  8  3  7  6  9 ]

		rule_2_3_4 = #breaks rule 2, 3 and 4
		[ 2  5  1  8  7  4  6  9  3 ;
        6  4  3  9  2  5  1  8  7 ; #two 1 in a row, column and a 3x3 box
        9  7  8  3  1  6  2  4  5 ; 
        8  6  7  1  4  9  5  3  2 ;
        5  1  4  6  3  2  9  7  8 ;
        3  9  2  7  5  8  4  1  6 ;
        4  3  6  5  9  7  8  2  1 ;
        7  8  9  2  6  1  3  5  4 ;
    	1  2  5  4  3  3  7  6  9 ]

		"""
		rule_2_3_4 = #breaks rule 2, 3 and 4
		[ 2  5  1  8  7  4  6  9  3 ;
        6  4  3  1  1  5  1  8  7 ; #two 1 in a row, column and a 3x3 box
        9  7  8  3  1  6  2  4  5 ; 
        8  6  7  1  4  9  5  3  2 ;
        5  1  4  6  3  2  9  7  8 ;
        3  9  2  7  5  8  4  1  6 ;
        4  3  6  5  9  7  8  2  1 ;
        7  8  9  2  6  1  3  5  4 ;
    	1  2  5  4  3  3  7  6  9 ]
		"""

		puzzle = 
    	[ 2  0  0  0  7  0  0  0  0 ;
        0  4  3  9  2  0  0  8  0 ;
        9  0  8  3  0  0  0  0  5 ;
        0  6  0  1  0  9  0  0  0 ;
        5  0  0  0  0  2  0  7  8 ;
        3  9  0  0  0  8  4  0  6 ;
        0  0  6  5  0  0  0  0  1 ;
        7  0  0  0  6  0  3  0  4 ;
    	0  2  5  4  0  0  7  0  9 ]

		korrekt = 
		[ 2  5  1  8  7  4  6  9  3 ;
        6  4  3  9  2  5  1  8  7 ;
        9  7  8  3  1  6  2  4  5 ; 
        8  6  7  1  4  9  5  3  2 ;
        5  1  4  6  3  2  9  7  8 ;
        3  9  2  7  5  8  4  1  6 ;
        4  3  6  5  9  7  8  2  1 ;
        7  8  9  2  6  1  3  5  4 ;
    	1  2  5  4  8  3  7  6  9 ]


		a = initFrom(puzzle)
		@test 4.0 == energy(a, rule_) #each rule was broken exactly once
		@test 6.0 == energy(a, rule_2_3_4) #rule 2, 3 and 4 were broken twice because one number appeared twice, which resulted in the following being broken: each digit appears exactly once
		
		question_5, answer_5 = readLineFrom(joinpath(@__DIR__,"sudoku_test.csv"), 5)
		question5_grid = convertToGrid(question_5)
		answer5_grid = convertToGrid(answer_5)
		q_5 = initFrom(question5_grid)
		@test 0.0 == energy(q_5, answer5_grid)
		wrong = deepcopy(answer5_grid)
		#if wrong[1,1] != 1
		if wrong[4,1] != 1
			#wrong[1,1] = 1
			wrong[4,1] = 1
		else
			#wrong[1,2] = 1
			wrong[4,2] = 1
		end
		#print(wrong)
		@test 0.0 < energy(q_5, wrong)
	end
end