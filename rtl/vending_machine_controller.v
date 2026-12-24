// Vending Machine Controller: accepts Rs 5 and Rs 10, product price Rs 15.
// out is registered: a glitch-free, one-clock pulse after the final coin.
// Each coin input must be a one-clock pulse. No change is returned.
module vending_machine_controller (
    input  wire       clk,
    input  wire       rst,   // asynchronous, active high
    input  wire [1:0] in,    // 01 = Rs 5, 10 = Rs 10, 00/11 = ignored
    output reg        out    // 1 = dispense
);
    localparam [1:0] S0  = 2'b00,   // Rs 0
                     S5  = 2'b01,   // Rs 5
                     S10 = 2'b10;   // Rs 10

    localparam [1:0] COIN5  = 2'b01,
                     COIN10 = 2'b10;

    reg [1:0] state;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S0;
            out   <= 1'b0;
        end else begin
            out <= 1'b0;
            case (state)
                S0:  if (in == COIN5)       state <= S5;
                     else if (in == COIN10) state <= S10;
                S5:  if (in == COIN5)       state <= S10;
                     else if (in == COIN10) begin state <= S0; out <= 1'b1; end
                S10: if (in == COIN5 || in == COIN10) begin state <= S0; out <= 1'b1; end
                default: state <= S0;
            endcase
        end
    end
endmodule
