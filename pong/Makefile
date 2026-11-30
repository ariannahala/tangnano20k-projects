sim:
	iverilog -g2012 -o sim.out rtl/blinky.v sim/tb_blinky.v
	vvp sim.out

wave: sim
	gtkwave tb_blinky.vcd

clean:
	rm -f sim.out tb_blinky.vcd