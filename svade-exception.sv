always_comb begin
  mmu_exception_valid = 1'b0;
  mmu_exception_cause = '0;

  if (pte_access_fault) begin
    mmu_exception_valid = 1'b1;
    unique case (access_type)
      INSTR_ACCESS: mmu_exception_cause = INSTR_PAGE_FAULT;
      LOAD_ACCESS : mmu_exception_cause = LOAD_PAGE_FAULT;
      STORE_ACCESS: mmu_exception_cause = STORE_PAGE_FAULT;
      default     : mmu_exception_cause = LOAD_PAGE_FAULT;
    endcase
  end
end