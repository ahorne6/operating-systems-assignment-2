Archie Horne 2025
# operating-systems-assignment-2
Considering a system with five processes P0 through P4 and three resources of type A, B, C. Resource type A has 10 instances, B has 5 instances and type C has 7 instances. Implement the Banker's algorithm to answer the following question: Is the system in a safe state? If Yes, then what is the safe sequence?

The Banker's algorithm works by assigning 'lines of credit' or maximums to processes requesting a resource. It must check whether it has enough of the resource to provide in order to assign a maximum. All allocation of resources must go through the Banker. A process may retrieve any resources allocated to it by the 'line of credit', up to the maximum it is allowed, which is based on the system's needs. 

This program takes input from a file, processes it, and returns whether the system is in a safe state (preventing deadock) or an unsafe state based on the contents. 

TO USE:
    Make sure the files are copied exactly as they are onto your linux/unix system.
    Use 'make run input.txt' to run the program. Other .txt files can be run, but must adhere to the formatting.

Example execution:
make run input.txt
n:5 | m:3 | resources available:{3, 3, 2} |
P0 | allocated:{0, 1, 0} | max:{7, 5, 3} |
P1 | allocated:{2, 0, 0} | max:{3, 2, 2} |
P2 | allocated:{3, 0, 2} | max:{9, 0, 2} |
P3 | allocated:{2, 1, 1} | max:{2, 2, 2} |
P4 | allocated:{0, 0, 2} | max:{4, 3, 3} |
System is in safe state.
The safe sequence is:
P1 -> P3 -> P4 -> P0 -> P2
