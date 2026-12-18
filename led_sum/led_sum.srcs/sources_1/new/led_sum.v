
module led_sum(
    input clk,
    input reset_n,
    output [3:0] led
    );

//两种参数化方式
    dff#(
         .MCONT(25000000-1)
    )
    dff_1(
        .clk(clk),
        .reset_n(reset_n),
        .led(led[0])
        );

    dff#(
        .MCONT(12500000-1)
    )
    dff_2(
        .clk(clk),
        .reset_n(reset_n),
        .led(led[1])
        );

    dff dff_3(
        .clk(clk),
        .reset_n(reset_n),
        .led(led[2])
        );
        defparam dff_3.MCONT=6250000-1;

    dff dff_4(
        .clk(clk),
        .reset_n(reset_n),
        .led(led[3])
        );
        defparam dff_4.MCONT = 2500000-1;
    





endmodule
