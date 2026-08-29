BUILD := build

all: run analyze

$(BUILD):
	mkdir -p $(BUILD)

compile: $(BUILD)
	iverilog -g2012 -o $(BUILD)/jtag.out rtl/jtag_tap.sv tb/tb_jtag.sv

run: compile
	vvp $(BUILD)/jtag.out | tee $(BUILD)/jtag.log

analyze:
	python3 scripts/analyze_log.py $(BUILD)/jtag.log

clean:
	rm -rf $(BUILD)
