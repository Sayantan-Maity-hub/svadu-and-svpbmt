typedef struct packed {
  logic valid;
  logic [PPN_W-1:0] ppn;
  logic r, w, x;
  logic a, d;
  logic [1:0] pbmt;
} tlb_entry_t;

case (pbmt)
  2'b00: mem_type = PMA;
  2'b01: mem_type = NC;
  2'b10: mem_type = IO;
  default: raise_page_fault = 1;
endcase