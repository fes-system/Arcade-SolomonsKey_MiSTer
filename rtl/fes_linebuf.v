// SPDX-License-Identifier: GPL-3.0-or-later
// FES: infer the two banks of the sprite line buffer on Agilex 5.
module LineDBuf (
    input wire rC,
    input wire [9:0] rA,
    output reg [6:0] rD,
    input wire rE,
    input wire wC,
    input wire [9:0] wA,
    input wire [6:0] wD,
    input wire wE
);
    // Both clocks are VCLKx4. The renderer and scanout use opposite banks.
    (* ramstyle = "no_rw_check" *) reg [6:0] pixels [0:1023];
    reg [6:0] pixel;
    integer i;
    initial begin
        for (i = 0; i < 1024; i = i + 1) pixels[i] = 7'd0;
        pixel = 7'd0;
        rD = 7'd0;
    end

    always @(posedge wC)
        if (wE) pixels[wA] <= wD;

    // The scan port clears after use. Preserve write-through and the
    // extra output register of the original RAM.
    always @(posedge rC) begin
        if (rE) pixels[rA] <= 7'd0;
        pixel <= rE ? 7'd0 : pixels[rA];
        rD <= pixel;
    end
endmodule
