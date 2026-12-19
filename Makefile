TESTBENCHES := $(wildcard labs/*/*_tb.v)
LABS := $(notdir $(TESTBENCHES:_tb.v=))
VPATH := $(sort $(dir $(TESTBENCHES)))

.PHONY: test list clean $(LABS)

test: $(LABS)
	@echo "All $(words $(LABS)) simulations passed."

list:
	@printf '%s\n' $(LABS)

$(LABS): %: build/%.vvp
	@cd build && vvp $*.vvp $(if $(filter 1,$(WAVES)),+waves)

build/%.vvp: %.v %_tb.v Makefile | build
	@iverilog -g2012 -Wall -s $*_tb -o $@ $(filter %.v,$^)

build:
	mkdir -p build

clean:
	$(RM) build/*.vvp build/*.vcd
