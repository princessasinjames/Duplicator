# RISC-V code to print a list
.globl _main

.data
	msg: .string "Please select a number from 1 to 10: "
.text
	_main:
		li a7, 4 # load instruction to a7
		la a0, msg # load string to a0
		ecall # perform the environment call
		
		li a7, 5 # read in an integer
		ecall # perform the environment call
		
		# case 1 comparison
		li t0, 1 # loads 1 into t0
		beq a0, t0, case1
		
		# case 2 comparison
		li t0, 2 # loads 2 into t0
		beq a0, t0, case2
		
		# case 3 comparison
		li t0, 3 # loads 3 into t0
		beq a0, t0, case3
		
		# case 4 comparison
		li t0, 4 # loads 4 into t0
		beq a0, t0, case4
		
		# case 5 comparison
		li t0, 5 # loads 5 into t0
		beq a0, t0, case5
		
		# case 6 comparison
		li t0, 6 # loads 6 into t0
		beq a0, t0, case6
		
		# case 7 comparison
		li t0, 7 # loads 7 into t0
		beq a0, t0, case7
		
		# case 8 comparison
		li t0, 8 # loads 8 into t0
		beq a0, t0, case8
		
		# case 9 comparison
		li t0, 9 # loads 9 into t0
		beq a0, t0, case9
		
		# case 10 comparison
		li t0, 10 # loads 10 into t0
		beq a0, t0, case10
		
		j default # jump to default
		
	case1:
		slli a0, a0, 1 # multiplies the number by 2
		li a7, 1 # instruction to print an integer
		ecall # perform the environment call
		j end # go to end
		
	case2:
		slli a0, a0, 1
		li a7, 1
		ecall
		j end
		
	case3:
		slli a0, a0, 1
		li a7, 1
		ecall
		j end
		
	case4:
		slli a0, a0, 1
		li a7, 1
		ecall
		j end
		
	case5:
		slli a0, a0, 1
		li a7, 1
		ecall
		j end

	case6:
		slli a0, a0, 1
		li a7, 1
		ecall
		j end
		
	case7:
		slli a0, a0, 1
		li a7, 1
		ecall
		j end
		
	case8:
		slli a0, a0, 1
		li a7, 1
		ecall
		j end
		
	case9:
		slli a0, a0, 1
		li a7, 1
		ecall
		j end

	case10:
		slli a0, a0, 1
		li a7, 1
		ecall
		j end
		
	default:
		li a7, 4 # load string printing instruction to a7
		la a0, msg # load string to a0
		ecall # perform the environment call
		j end # go to end
		
	end:
		li a7, 10 # exit program
		ecall # perform the environment call