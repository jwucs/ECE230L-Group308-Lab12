# Number Theory: Addition
## Name
Jason Wu
## Summary
In this lab, we implemented 2 finite state machines utilizing a Binary implementation and a Onehot implementation in Verilog.
## Lab Questions

### Compare and contrast One Hot and Binary encodings
Onehot and Binary encodings are very similiar as they both utilize flipflops but onehot uses a N amount of D Flip Flops and binary uses a log base 2 N amount of D Flip Flops which means implementing One Hot would be way quicker.
### Which method did your team find easier, and why?
I found that implementing the One Hot way easier since the equations weren't that long and the K-map was way easier thank the binary one.
### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
I think that binary would be significantly better for if the finite atomata has a lot more state since log is way better in terms of time complexity. I think OneHot would be best used for smaller atomata and if you don't feel like implementing Binary since it is a little harder to implement.
