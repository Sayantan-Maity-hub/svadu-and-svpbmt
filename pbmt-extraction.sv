typedef enum logic [1:0] {
  PBMT_PMA = 2'b00,
  PBMT_NC  = 2'b01,
  PBMT_IO  = 2'b10,
  PBMT_RSVD = 2'b11
} pbmt_t;

pbmt_t pte_pbmt;

always_comb begin
  pte_pbmt = pbmt_t'(pte[62:61]);
end