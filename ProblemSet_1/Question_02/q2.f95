Program question_2

Implicit none
Integer :: statA, statB, i, j
Integer :: matA(4, 4), matB(4, 4)

Open(30, file="output.txt", action="write")

!Reading initial arrays upto an arbitrarily large index

Open(10, file='matA.txt', action='read', Iostat=statA)
Open(20, file='matB.txt', action='read', Iostat=statB)

!Initialize matrices
do i = 1, 4
    Read(10, *, Iostat=statA) matA(i, :4) 
    Read(20, *, Iostat=statB) matB(i, :4)
end do

!Add corresponding elements
do i = 1, 4
    Write(30, *) matA(i, :4) + matB(i, :4)
end do

end program question_2