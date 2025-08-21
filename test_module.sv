module test_module
#(
parameter DATA_W = 8
)
(
input logic clk_in,
input logic reset_in,
input logic [(DATA_W - 1) : 0] data_in,

output logic [(DATA_W - 1) : 0] out_0, 
output logic out_valid_0, 
output logic [(DATA_W - 1) : 0] out_1, 
output logic out_valid_1, 
output logic [(DATA_W - 1) : 0] out_2, 
output logic out_valid_2, 
output logic [(DATA_W - 1) : 0] out_3, 
output logic out_valid_3 
);


reg [(DATA_W - 1) : 0] out_reg    [3:0];
logic [(DATA_W - 1) : 0] hist       [3:0];
reg [(DATA_W - 1):0]hueg;
reg [3:0]out_valid_reg;

reg check;
reg out_first;
logic [2:0] match_idx;
logic [1:0] dec;
bit found;
logic [3:0] find;
logic [3:0] match_inx;
always @(posedge clk_in) begin
    if (reset_in == 0) begin
        out_reg[0] <= 0;
        out_reg[1] <= 0;
        out_reg[2] <= 0;
        out_reg[3] <= 0;
        out_valid_reg <= 0;
        hist[0] <= 0;
        hist[1] <= 0;
        hist[2] <= 0;
        hist[3] <= 0;
        match_inx <= 0; 
        match_idx <= 0; 
        dec <= 0;
        find <= 0;
        hueg <= 0;
        check <= 0;
        found = 0;
        out_first <= 0;
    end
    else begin
        hueg <= data_in;
        out_reg[0] <= hueg;


    found = 0;
    for (int i = 0; i < match_inx; i++) begin
        if (out_reg[i] == hueg) begin
            dec = i;
            found = 1;
        end
    end

    if (!found && match_inx < 4) begin
        dec = match_inx;
    end
    
        if (match_inx < 3 && dec == match_inx) begin
            match_idx <= match_idx + 1;
        end
        match_inx <= match_idx;  

        for (int i = 1; i < 4; i++) begin
            if (i < dec + 1)begin
                out_reg[i] <= out_reg[i - 1];
                if (out_valid_reg[i-1] == 1)
                    out_valid_reg[i] <= 1;
            end
            else
                out_reg[i] <= out_reg[i];
        end
    out_first <= 1;
    out_valid_reg[0] <= out_first;
    end



 
assign out_0 = out_reg[0];
assign out_1 = out_reg[1];
assign out_2 = out_reg[2];
assign out_3 = out_reg[3];
assign out_valid_0 = out_valid_reg[0];
assign out_valid_1 = out_valid_reg[1];
assign out_valid_2 = out_valid_reg[2];
assign out_valid_3 = out_valid_reg[3];

end
endmodule