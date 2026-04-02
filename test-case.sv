# Example: Svade A-bit fault test

# Step 1: Setup page table entry with A=0
li t0, PTE_ADDR
li t1, 0x...   # A=0, D=1, valid leaf PTE
sd t1, 0(t0)

# Step 2: Attempt load access
lw t2, 0(x10)

# Expected Result:
# → Load Page Fault should be raised

# Svpbmt Reserved Encoding Test

# Set PBMT = 11 (reserved)
li t0, PTE_ADDR
li t1, 0x...  # PBMT = 11
sd t1, 0(t0)

# Access memory
lw t2, 0(x10)

# Expected:
# → Page Fault (invalid PBMT encoding)