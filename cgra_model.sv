function cgra_model(ptx_inst_t ptx[], input integer gpr_i[32], input integer sp_i[12],
    input logic pred_i[16], output int gpr_o[32], output logic pred_o[16],
    output integer address_o[4], output integer data_o[4]);

    wire_t w_int [integer];
    integer result;

    foreach(ptx[key]) begin
        case(ptx[key])
            MOV:
                if(type(key) == wire_t) begin
                    w_int[ptx[key][0]] = wire_t'(reg_i[int'(ptx[key][1])]);
                end else if(type(ptx[key]) == type(reg_t)) begin
                    reg_o[int'(ptx[key][0])] = int'(ptx[key][1]);
                end
            ADD:
                begin
                    assert(type(ptx[key][1]) == type(ptx[key][2]));
                    if(type(ptx[key][1]) == reg_t) begin
                        result = gpr_i[int'(ptx[key][1])] + gpr_i[int'(ptx[key][2])];
                    end else begin
                        result = w_int[ptx[key][1]] + w_int[ptx[key][2]];
                    end
                    if(type(key) == reg_t) begin
                        gpr_o[int'(ptx[key])] = result;
                    end else begin
                        w_int[int'(ptx[key])] = result;
                    end
                end
            SUB:
                begin
                    assert(type(ptx[key][1]) == type(ptx[key][2]));
                    if(type(ptx[key][1]) == reg_t) begin
                        result = gpr_i[int'(ptx[key][1])] - gpr_i[int'(ptx[key][2])];
                    end else begin
                        result = w_int[ptx[key][1]] - w_int[ptx[key][2]];
                    end
                    if(type(key) == reg_t) begin
                        gpr_o[int'(ptx[key])] = result;
                    end else begin
                        w_int[int'(ptx[key])] = result;
                    end
                end
            DIV:
            MUL_U:
                begin
                    assert(type(ptx[key][1]) == type(ptx[key][2]));
                    logic [63:0] mul_result;
                    if(type(ptx[key][1]) == reg_t) begin
                        mul_result = gpr_i[int'(ptx[key][1])] * gpr_i[int'(ptx[key][2])];
                    end else begin
                        mul_result = w_int[ptx[key][1]] * w_int[ptx[key][2]];
                    end
                    result = mul_result[63:32];
                    if(type(key) == reg_t) begin
                        gpr_o[int'(ptx[key])] = result;
                    end else begin
                        w_int[int'(ptx[key])] = result;
                    end
                end
            MUL_L:
                begin
                    assert(type(ptx[key][1]) == type(ptx[key][2]));
                    logic [63:0] mul_result;
                    if(type(ptx[key][1]) == reg_t) begin
                        mul_result = gpr_i[int'(ptx[key][1])] * gpr_i[int'(ptx[key][2])];
                    end else begin
                        mul_result = w_int[ptx[key][1]] * w_int[ptx[key][2]];
                    end
                    result = mul_result[31:0];
                    if(type(key) == reg_t) begin
                        gpr_o[int'(ptx[key])] = result;
                    end else begin
                        w_int[int'(ptx[key])] = result;
                    end
                end
            AND:
                begin
                    assert(type(ptx[key][1]) == type(ptx[key][2]));
                    if(type(ptx[key][1]) == reg_t) begin
                        result = gpr_i[int'(ptx[key][1])] & gpr_i[int'(ptx[key][2])];
                    end else begin
                        result = w_int[ptx[key][1]] & w_int[ptx[key][2]];
                    end
                    if(type(key) == reg_t) begin
                        gpr_o[int'(ptx[key])] = result;
                    end else begin
                        w_int[int'(ptx[key])] = result;
                    end
                end
            OR:
            XOR:
            NEG:
            MAD:
            SETP:
            FMA:
            SQRT:
        endcase
    end
     

endfunction : cgra_model
