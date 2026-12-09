// Formal constraints for the slave, written as SVA assumes.
// (fvassume -expr only accepts boolean expressions, not ##/|-> sequences.)
module I2C_assume_sva (
    input logic                  clk,
    input logic                  reset_n,
    input state_t                present_state,
    input logic [ADDR_WIDTH-1:0] m_addr,
    input logic                  m_rd_wrn,
    input logic                  illegal_addr,
    input logic                  stop
);

    logic legal_write_done;
    always_comb
        legal_write_done = (present_state == SEND_WRITE_ACK) && stop && !illegal_addr;

    // Prevent multiple legal writes before a read
    asm_single_write : assume property (
        @(posedge clk) disable iff (!reset_n)
        not (legal_write_done ##[1:$] legal_write_done)
    );

    // Address stays stable while the slave is answering a legal read
    asm_stable_read_addr : assume property (
        @(posedge clk) disable iff (!reset_n)
        (present_state == SEND_ADDR_ACK && m_rd_wrn == 1 && !illegal_addr)
            |-> (m_addr == $past(m_addr, 1))
    );

endmodule

bind I2C_slave I2C_assume_sva assume_slave (
    .clk           (clk),
    .reset_n       (reset_n),
    .present_state (present_state),
    .m_addr        (m_addr),
    .m_rd_wrn      (m_rd_wrn),
    .illegal_addr  (illegal_addr),
    .stop          (stop)
);
