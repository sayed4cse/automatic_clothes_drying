.PHONY: all sim figures test clean
all: sim test
sim:
	$(MAKE) -C simulation run
figures:
	python3 figures/scripts/make_all.py
test: sim
	python3 tests/check_simulation.py
	python3 tests/check_figures.py
clean:
	$(MAKE) -C simulation clean
