typedef struct packed {
  logic        valid;
  logic [PPN_W-1:0] ppn;
  logic        r, w, x, u, g, a, d;
  pbmt_t       pbmt;
} tlb_entry_meta_t;