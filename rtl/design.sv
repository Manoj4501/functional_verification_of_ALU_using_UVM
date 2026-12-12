module alu (
  input logic [3:0] A, 
  input logic [3:0] B, 
  input logic [2:0] opcode,
  output logic [3:0]  res,
  output logic carry, zero_flag, ovf, neg
);
  
  reg [4:0] temp;
  
  always_comb begin
    res = '0;
    carry  =1'b0;
    ovf = 1'b0;
    temp = '0;
    
    case(opcode)
      3'b000: begin
        temp = {1'b0, A} + {1'b0, B};
        res = temp[3:0];
        carry = temp[4];
        
        ovf = (~A[3] ^ B[3]) & (res[3] ^ A[3]);
      end
      
      3'b001: begin
        res = A-B;
        ovf = (A[3] ^ B[3]) & (res[3] ^ A[3]);
      end
      
      3'b010: res = A & B;
      3'b011: res = A | B;
      3'b100: res = A ^ B;
      3'b101: res = ~A;
      3'b110: res = A << 1'b1;
      3'b111: res = A >> 1'b1;
    endcase
    neg = res[3];
    zero_flag = (res == 4'b0000);
  end
endmodule
