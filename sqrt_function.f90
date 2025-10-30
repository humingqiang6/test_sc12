! Fortran function to calculate the square root
real function my_sqrt(x)
    implicit none
    real, intent(in) :: x
    
    ! Calculate square root using Newton's method
    real :: guess, new_guess
    integer :: i
    
    ! Check for negative input
    if (x < 0.0) then
        print *, 'Error: Cannot calculate square root of negative number'
        my_sqrt = -1.0  ! Return error value
        return
    end if
    
    if (x == 0.0) then
        my_sqrt = 0.0
        return
    end if
    
    guess = x / 2.0  ! Initial guess
    
    ! Iterate to improve the guess
    do i = 1, 20  ! Maximum 20 iterations
        new_guess = 0.5 * (guess + x / guess)  ! Newton's method formula
        if (abs(new_guess - guess) < 1.0e-10) then  ! Convergence check
            exit
        end if
        guess = new_guess
    end do
    
    my_sqrt = new_guess
end function my_sqrt

! Example program to test the function
program test_sqrt
    implicit none
    real :: my_sqrt  ! Declare the function
    real :: input_val
    
    print *, 'Testing the square root function:'
    
    input_val = 25.0
    print *, 'Square root of', input_val, 'is', my_sqrt(input_val)
    
    input_val = 16.0
    print *, 'Square root of', input_val, 'is', my_sqrt(input_val)
    
    input_val = 2.0
    print *, 'Square root of', input_val, 'is', my_sqrt(input_val)
    
    input_val = 0.0
    print *, 'Square root of', input_val, 'is', my_sqrt(input_val)
end program test_sqrt