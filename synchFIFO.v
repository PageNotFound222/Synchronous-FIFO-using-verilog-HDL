module synchFIFO(clk, reset, wr_en, rd_en, data_in, data_out, full, empty);
input clk, reset, wr_en, rd_en;
input [7:0] data_in;
output reg [7:0] data_out;
output full, empty;

reg [7:0] mem [0:7];
reg [2:0] write_ptr;
reg [2:0] read_ptr;
reg [3:0] count;

wire write_accept;
wire read_accept;

assign full = (count == 4'd8);
assign empty = (count == 4'd0);

assign write_accept = wr_en && !full;
assign read_accept = rd_en && !empty;

always @(posedge clk)
begin
    if (reset == 1'b1)
    begin
        write_ptr <= 0;
        read_ptr <= 0;
        count <= 0;
        data_out <= 0;
    end
    else
    begin
        // WRITE OPERATION
        if (write_accept)
        begin
            mem[write_ptr] <= data_in;

            if (write_ptr == 3'd7)
                write_ptr <= 0;
            else
                write_ptr <= write_ptr + 1'b1;
        end

        // READ OPERATION
        if (read_accept)
        begin
            data_out <= mem[read_ptr];

            if (read_ptr == 3'd7)
                read_ptr <= 0;
            else
                read_ptr <= read_ptr + 1'b1;
        end

        // COUNTER LOGIC
        if (write_accept && !read_accept)
            count <= count + 1'b1;

        else if (read_accept && !write_accept)
            count <= count - 1'b1;

        else
            count <= count;
    end
end

endmodule
