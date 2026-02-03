Program question_3

Implicit none
Integer :: statA, statB, i, j
Integer :: matA(3, 3), matB(3, 3), matC(3, 3)

Open(30, file="output.txt", action="write")

Open(10, file='matC.txt', action='read', Iostat=statA)
Open(20, file='matD.txt', action='read', Iostat=statB)

!Initialize matrices
do i = 1, 4
    Read(10, *, Iostat=statA) matA(i, :3) 
    Read(20, *, Iostat=statB) matB(i, :3)
end do

!Multiply corresponding elements
do i = 1, 3
    do j = 1, 3
        matC(i, j) = matA(i, 1)*matB(1, j) + matA(i, 2)*matB(2, j) + matA(i, 3)*matB(3, j)
    end do
end do

!Write out to output
do i = 1, 3
    Write(30, *) matC(i, :3)
end do
end program question_3