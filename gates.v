module gates(
    input a1,
    input a2,
    input o1,
    input o2,
    output o3,
    output a3
    );
    
    assign o3 = o1 | o2;
    assign a3 = a1 & a2;
endmodule
