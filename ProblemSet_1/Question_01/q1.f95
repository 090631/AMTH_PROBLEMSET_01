Program question_1
Implicit none
Integer :: statA, statB, i, length
Integer :: arrA(255), arrB(255), arrA_(255), arrB_(255)

Open(30, file="output.txt", action="write")

!Reading initial arrays upto an arbitrarily large index
Open(10, file='arrayA.txt', action='read', Iostat=statA)
Open(20, file='arrayB.txt', action='read', Iostat=statB)
Read(10, *, Iostat=statA) arrA(:255) !IOSTAT to handle end of array error
Read(20, *, Iostat=statB) arrB(:255)
Close(10)
Close(20)
!Re-read the data
Open(10, file='arrayA.txt', action='read', Iostat=statA)
Open(20, file='arrayB.txt', action='read', Iostat=statB)
Read(10, *, Iostat=statA) arrA_(:255)
Read(20, *, Iostat=statB) arrB_(:255)
Close(10)
Close(20)

!Compare two arrays to locate inconsistency of elements caused by garbage null inputs
Do i = 1, 255
    if(arrA(i) /= arrA_(i)) then
        length = i - 1 !Length of array will be one less than the first instance of garbage data 
        Exit 
    end if
end do

Write(30, 100) arrB(:length) + arrA(:length) !Add upto length
100 Format (*(I0, 1X)) 

end program question_1