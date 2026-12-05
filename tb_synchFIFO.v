`timescale 1ns/1ps
module tb_synchFIFO;
reg clk;
reg reset;
reg wr_en;
reg rd_en;
reg [7:0] data_in;
wire [7:0] data_out;
wire full;
wire empty;
synchFIFO uut (
    .clk(clk),
    .reset(reset),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end
integer i;
integer errors;
reg [7:0] expected_data [0:7];
initial begin

    errors = 0;

    reset = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    // Expected FIFO data
    expected_data[0] = 10;
    expected_data[1] = 20;
    expected_data[2] = 30;
    expected_data[3] = 40;
    expected_data[4] = 50;
    expected_data[5] = 60;
    expected_data[6] = 70;
    expected_data[7] = 80;

    // RESET
    $display("\n========== FIFO RESET ==========");

    repeat(2) @(posedge clk);
    @(negedge clk);
    reset = 0;

    if (empty && !full)
        $display("PASS: Reset successful");
    else begin
        $display("FAIL: Reset unsuccessful");
        errors = errors + 1;
    end
    $display("\n========== WRITE TEST ==========");

    for (i = 0; i < 8; i = i + 1) begin

        @(negedge clk);
        wr_en = 1;
        data_in = expected_data[i];

        @(posedge clk);
        #1;

        $display("WRITE: Data = %0d | Count = %0d",
                 data_in, uut.count);
    end
    @(negedge clk);
    wr_en = 0;

    if (full) begin
        $display("PASS: FIFO FULL");
    end
    else begin
        $display("FAIL: FIFO did not become full");
        errors = errors + 1;
    end
    $display("\n========== READ TEST ==========");

    for (i = 0; i < 8; i = i + 1) begin

        @(negedge clk);
        rd_en = 1;

        @(posedge clk);
        #1;

        if (data_out === expected_data[i]) begin
            $display("PASS: Read = %0d", data_out);
        end
        else begin
            $display("FAIL: Expected = %0d, Got = %0d",
                     expected_data[i], data_out);
            errors = errors + 1;
        end

    end

    @(negedge clk);
    rd_en = 0;

    if (empty) begin
        $display("PASS: FIFO EMPTY");
    end
    else begin
        $display("FAIL: FIFO did not become empty");
        errors = errors + 1;
    end
    $display("\n========== SIMULTANEOUS TEST ==========");

    // First write one value
    @(negedge clk);
    wr_en = 1;
    rd_en = 0;
    data_in = 8'd55;

    @(posedge clk);
    #1;

    // Read old value and write new value together
    @(negedge clk);
    wr_en = 1;
    rd_en = 1;
    data_in = 8'd66;

    @(posedge clk);
    #1;

    if (data_out == 55 && uut.count == 1) begin
        $display("PASS: Simultaneous read/write");
    end
    else begin
        $display("FAIL: Simultaneous operation");
        errors = errors + 1;
    end

    // Disable operations
    @(negedge clk);
    wr_en = 0;
    rd_en = 0;

    // Read remaining value
    @(negedge clk);
    rd_en = 1;

    @(posedge clk);
    #1;

    if (data_out == 66) begin
        $display("PASS: Remaining data = 66");
    end
    else begin
        $display("FAIL: Expected 66, got %0d", data_out);
        errors = errors + 1;
    end

    @(negedge clk);
    rd_en = 0;
    #10;

    $display("\n========== FINAL RESULT ==========");

    if (errors == 0)
        $display("ALL TESTS PASSED!");
    else
        $display("TESTS FAILED: %0d errors", errors);

    $display("==================================");

    $finish;
end
initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_synchFIFO);
end

endmodule
