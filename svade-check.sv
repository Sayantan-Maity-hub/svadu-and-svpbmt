logic svade_en;
logic pte_access_fault;
logic is_store_access;
logic is_fetch_or_load;

always_comb begin
  pte_access_fault = 1'b0;

  if (svade_en && pte_is_leaf) begin
    if ((is_fetch_or_load || is_store_access) && (pte.a == 1'b0)) begin
      pte_access_fault = 1'b1;
    end
    else if (is_store_access && (pte.d == 1'b0)) begin
      pte_access_fault = 1'b1;
    end
  end
end