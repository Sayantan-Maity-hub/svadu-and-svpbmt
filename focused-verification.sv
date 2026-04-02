# Pseudo-test idea:
# 1. Build leaf PTE with A=0, D=0
# 2. Map test page in Sv39
# 3. Attempt load  -> expect page fault under Svade
# 4. Attempt store -> expect page fault under Svade
# 5. Repeat with PBMT encodings and reserved values