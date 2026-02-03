Program question_4

Implicit none
Integer :: statA, statB, i, j
Integer :: matA(3, 3), matT(3, 3), trace = 0, det = 0
Logical :: invertible = .true., symmetric = .true., skew_sym = .true.

Open(30, file="output.txt", action="write")
Open(10, file='matC.txt', action='read', Iostat=statA)

!Initialize matrices
do i = 1, 4
    Read(10, *, Iostat=statA) matA(i, :3) 
end do

!Add corresponding elements
do i = 1, 3
    do j = 1, 3
        matT(i, j) = matA(j, i)
        
        !Adding up the main diagonal
        if(i == j) then
          trace = trace + matA(i, j)
        end if

        !True until proven false 
        if(matA(i, j) /= matA(j, i)) then
          symmetric = .false.
        end if
        if(matA(i, j) /= -matA(j, i)) then
          skew_sym = .false.
        end if
    end do
end do

do i = 1, 3
    det = det + (matA(mod(i+2, 3)+1, 1)*matA(mod(i, 3)+1, 2)*matA(mod(i+1, 3)+1, 3)) &
              - (matA(mod(i+2, 3)+1, 3) * matA(mod(i, 3)+1, 2) * matA(mod(i+1, 3)+1, 1))
end do

if (det == 0) Invertible = .false.

write(30, 100)trace, symmetric, skew_sym, Invertible
100 Format(&
"Trace          = ", I0, /&
"symmetric      = ", L, /&
"skew symmetric = ", L, /&
"Invertible     = ", L, /&
"Transpose      = ")

do i = 1, 3
    Write(30, *) matT(i, :3)
end do
end program question_4