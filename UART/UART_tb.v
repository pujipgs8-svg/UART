
`timescale 1ns/1ps

module uart_tx_tb;

    reg        clk;
    reg        rst;
    reg        tx_start;
    reg  [7:0] tx_data;

    wire       tx;
    wire       busy;

    uart_tx #(
        .CLKS_PER_BIT(4)
    ) uut (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .busy(busy)
    );

    // Clock: 10 ns period
    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t TX=%b Busy=%b Data=%h",
                 $time, tx, busy, tx_data);

        clk      = 0;
        rst      = 1;
        tx_start = 0;
        tx_data  = 8'h00;

        #20;
        rst = 0;

        // Transmit ASCII 'A' = 0x41
        #10;
        tx_data  = 8'h41;
        tx_start = 1;

        #10;
        tx_start = 0;

        // Wait until transmission completes
        #500;

        $finish;
    end

endmodule
