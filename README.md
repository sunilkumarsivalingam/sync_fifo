# Projects Detail
1. Synchronous FIFO
2. Operation at a clk frequency of 100MHz
3. Synchronous High Reset
4. Includes both Design and Test Bench
5. Design - Parameterised and SV based
6. Test Bench - Pure SV Based

# Simulation Commands
chmod +x run.sh
./run.sh

# Test Plan

1. Reset test - initial reset and reset during traffic.
2. Sanity test - write known data and verify FIFO ordering.
3. Read/write test - write-only, read-only, and simultaneous operations.
4. Full/overflow test - attempt writes while full; confirm no corruption.
5. Empty/underflow test - attempt reads while empty; confirm output holds.
6. Boundary test - simultaneous read/write when empty, partially full, and full.
7. Pointer wraparound test - repeatedly fill and drain the FIFO.
8. Random stress test - 2,000+ constrained-random transactions.