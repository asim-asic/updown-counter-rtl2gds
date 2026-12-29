# 8-bit up-down counter: RTL to GDSII
ROOT  := $(CURDIR)
BUILD := $(ROOT)/build
RTL   := $(ROOT)/rtl/counter.v
TB    := $(ROOT)/tb/tb_counter.v
UVM   := $(ROOT)/uvm
OL    := $(ROOT)/openlane
NET   := $(ROOT)/netlist/counter_final.v
LIC   ?= $(HOME)/lic.sh
LOG   := $(BUILD)/uvm/uvm.log
PDK   ?= $(HOME)/.volare/volare/sky130/versions/0fe599b2afb6708d281543108caf8310912f54af/sky130A
LIB   ?= $(PDK)/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
CELLS := $(PDK)/libs.ref/sky130_fd_sc_hd/verilog
OPENLANE := python3 -m openlane --dockerized

.PHONY: all format lint sim wave uvm synth docker openlane timing gls layout clean
.NOTPARALLEL:

all: format lint sim uvm synth openlane timing gls
	@echo "RTL to GDSII DONE"

format:
# Rewrite source files in a consistent style
	verible-verilog-format --inplace $(RTL) $(TB) $(UVM)/*.sv
# Report success (runs only if the steps above passed)
	@echo ">>> Formatting done"

lint:
# Check the RTL for mistakes without simulating
	verilator --lint-only -Wall $(RTL)
# Report success (runs only if the steps above passed)
	@echo ">>> Linted successfully"

sim:
# Create the output folder(s)
	mkdir -p $(BUILD)/sim
# Compile RTL and testbench
	iverilog -o $(BUILD)/sim/tb_counter.out $(RTL) $(TB)
# Run the plain simulation
	cd $(BUILD)/sim && vvp tb_counter.out
# Report success (runs only if the steps above passed)
	@echo ">>> Simulation finished (check the waveform: make wave)"

wave: sim
# Open the waveform
	gtkwave $(BUILD)/sim/counter.vcd

uvm:
# Remove the previous UVM run
	rm -rf $(BUILD)/uvm
# Create the output folder(s)
	mkdir -p $(BUILD)/uvm
# Create the Questa work library
	cd $(BUILD)/uvm && vlib work
# Compile RTL, interface and UVM testbench
	cd $(BUILD)/uvm && vlog -sv +incdir+$(UVM) $(RTL) $(UVM)/counter_if.sv $(UVM)/tb_top.sv
# Run the UVM test with the license wrapper
	cd $(BUILD)/uvm && $(LIC) vsim -c tb_top -l $(LOG) -do "run -all; quit -f"
# Fail unless the log has no UVM or assertion errors
	@grep -Eq 'UVM_ERROR : +0' $(LOG) && grep -Eq 'UVM_FATAL : +0' $(LOG) \
		&& ! grep -Eq '\*\* (Error|Fatal)' $(LOG) \
		&& echo ">>> UVM verification passed" || { echo "UVM FAIL, see $(LOG)"; exit 1; }

synth:
# Create the output folder(s)
	mkdir -p $(BUILD)/synth
# Give the cell library a short name
	ln -sf $(LIB) $(BUILD)/synth/sky130.lib
# Synthesize to SkyWater cells
	cd $(BUILD)/synth && yosys -l synth.log -s $(ROOT)/synthesis/synth.ys
# Show cell count and area
	cat $(BUILD)/synth/area.rpt
# Report success (runs only if the steps above passed)
	@echo ">>> Synthesis completed"

docker:
# Start Docker if it is not running
	@docker info >/dev/null 2>&1 || { sudo service docker start && sleep 5; }

openlane: docker
# Run OpenLane up to GDSII
	cd $(OL) && $(OPENLANE) config.json
# Report success (runs only if the steps above passed)
	@echo ">>> OpenLane completed, GDSII generated"

timing:
# Print slack and area from the latest run
	@run=$$(ls -td $(OL)/runs/RUN_* | head -1); echo "$$run"; \
	grep -E '"timing__(setup|hold)__(ws|tns)"|"design__instance__area"' $$run/final/metrics.json
# Report success (runs only if the steps above passed)
	@echo ">>> Timing summary printed (check that ws is positive)"

gls:
# Create the output folder(s)
	mkdir -p $(BUILD)/gls $(ROOT)/netlist
# Copy the final netlist from the latest run
	cp $$(ls -td $(OL)/runs/RUN_* | head -1)/final/nl/counter.nl.v $(NET)
# Compile the netlist with the SkyWater cell models
	cd $(BUILD)/gls && iverilog -DFUNCTIONAL -DUNIT_DELAY='#1' -o gls.out \
		$(CELLS)/primitives.v $(CELLS)/sky130_fd_sc_hd.v $(NET) $(ROOT)/tb/tb_gls.v
# Run the gate-level simulation and save the log
	cd $(BUILD)/gls && vvp gls.out | tee gls.log
# Fail unless the testbench reported PASS
	grep -q PASS $(BUILD)/gls/gls.log
# Report success (runs only if the steps above passed)
	@echo ">>> Gate-level simulation passed"

layout: docker
# Open the GDS in KLayout
	cd $(OL) && $(OPENLANE) --last-run --flow openinklayout config.json

clean:
# Delete generated files
	rm -rf $(BUILD)
# Report success (runs only if the steps above passed)
	@echo ">>> Cleaned build folder"
