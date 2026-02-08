module TOP(
    input a1,
    input a2,
    input a3,
    input a4,
    input b1,
    input b2,
    input b3,
    input b4,
    output o1,
    output o2,
    output o3,
    output o4,
    output o5
    );
    
    
    function automatic doubleXor (a,b,c);
        doubleXor = a ^ (b ^ c);
    endfunction 
    
    function automatic newCarry (a,b,c);
        newCarry = (a & b) | ((a & c) | (c & b));
    endfunction 
    
    
    assign o1 = doubleXor(a1, b1, 0);
    assign o2 = doubleXor(a2,b2, newCarry(a1,b1,0));
    assign o3 = doubleXor(a3,b3, newCarry(a2,b2, newCarry(a1,b1, 0)));
    assign o4 = doubleXor(a4,b4, newCarry(a3,b3, newCarry(a2,b2, newCarry(a1,b1, 0))));
    assign o5 = newCarry(a4,b4,newCarry(a3,b3, newCarry(a2,b2, newCarry(a1,b1, 0))));
    
endmodule
