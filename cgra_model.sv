function cgra_model(ptx_inst_t ptx[], input integer gpr_i[32], input integer sp_i[12], 
    input logic pred_i[16], output int gpr_o[32], output logic pred_o[16], 
    output integer address_o[4], output integer data_o[4]);

    wire_t intermediates [integer];
    integer result;
    
    foreach(ptx[key]) begin
        case(ptx[key])
            MOV:
                if(type(key) == wire_t)) begin
                    intermediates[ptx[key][0]] = wire_t`(reg_i[int'(ptx[key][1])])
                end else if(type(ptx[key]) == type(reg_t))) begin
                    reg_o[int'(ptx[key][0])] = int'(ptx[key][1]);
                end
            ADD:
                if(type(key) == wire_t) begin
                    assert(type(ptx[key][1]) == type(ptx[key][2]))
                    if() begin
                        integer result = integer'(int'(ptx[key][1])) + integer'();
                    end
                    if(type(ptx[key][1]) == reg_t) begin
                        intermediates[ptx[key][0]] = wire_t`(reg_i[int'(ptx[key][1])] + reg_i[int'(ptx[key][2])]);
                    end else begin
                        intermediates[ptx[key][0]] = wire_t`(reg_i[int'(ptx[key][1])] + reg_i[int'(ptx[key][2])]);
                    end
                end else if(type(key) == reg_t) begin
                    reg_o[int'(ptx[key][0]] = int'(ptx[key][1]) + int'(ptx[key][2]); 
                end
            SUB:
            DIV:
            MUL:
            AND:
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
