always_comb begin
  pbmt_fault = 1'b0;

  if (svpbmt_en) begin
    if (!pte_is_leaf && (pte[62:61] != 2'b00))
      pbmt_fault = 1'b1;

    if (pte_is_leaf && (pte[62:61] == 2'b11))
      pbmt_fault = 1'b1;
  end
end