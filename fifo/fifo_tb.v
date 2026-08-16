`timescale 1ns/1ps

module fifo_tb;

    reg clk;
    reg reset;
    reg wr_en;
    reg rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full;
    wire empty;

    fifo uut (
        .clk(clk),
        .reset(reset),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    initial begin

        $monitor("Time=%0t | WR=%b | RD=%b | DATA_IN=%h | DATA_OUT=%h | FULL=%b | EMPTY=%b",
                 $time, wr_en, rd_en, data_in, data_out, full, empty);

        clk = 0;
        reset = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 8'h00;

        #10;
        reset = 0;

        // Write 10
        #10;
        wr_en = 1;
        data_in = 8'h10;

        #10;
        wr_en = 0;

        // Write 20
        #10;
        wr_en = 1;
        data_in = 8'h20;

        #10;
        wr_en = 0;

        // Write 30
        #10;
        wr_en = 1;
        data_in = 8'h30;

        #10;
        wr_en = 0;

        // Read first value
        #10;
        rd_en = 1;

        #10;
        rd_en = 0;

        // Read second value
        #10;
        rd_en = 1;

        #10;
        rd_en = 0;

        // Read third value
        #10;
        rd_en = 1;

        #10;
        rd_en = 0;

        #20;

        $finish;
    end

endmodule