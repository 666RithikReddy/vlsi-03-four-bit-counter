# Four-bit synchronous counter

[Read the project report](Project_03.pdf)

## Reproduce the results

Run the following command in this directory. The recorded results are in output.txt.

    iverilog -g2012 -s tb -o simulation *.v && vvp simulation

Open trace.vcd in GTKWave to inspect the simulation.
