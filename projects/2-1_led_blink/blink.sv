module blink (
    input               CLK,
    input               RST,
    output logic [2:0]    LED_RGB
);

    /* カウンタ用のパラメータ定義 */
    localparam int CNT26_MAX = 26'h3ffffff;
    localparam int CNT3_MAX  = 3'd4;

    /* システムクロックの分周 */
    logic [25:0] cnt26;
    
    always_ff @( posedge CLK ) begin
        if ( RST ) begin
            cnt26 <= 26'h0;
        end else begin
            cnt26 <= cnt26 + 1'b1;
        end
    end

    /* 分周用カウンタのすべての桁が 1 */
    logic ledcnten;
    assign ledcnten = (cnt26 == CNT26_MAX);

    /* LED 用の5進カウンタ */
    logic [2:0] cnt3;

    always_ff @( posedge CLK ) begin
        if ( RST ) begin
            cnt3 <= 3'b0;
        end else if ( ledcnten ) begin
            if ( cnt3 == CNT3_MAX ) begin
                cnt3 <= 3'b0;
            end else begin
                cnt3 <= cnt3 + 1'b1;
            end
        end
    end

    /* LED デコーダ */
    always_comb begin
        case ( cnt3 )
            3'd0:    LED_RGB = 3'b100;
            3'd1:    LED_RGB = 3'b010;
            3'd2:    LED_RGB = 3'b001;
            3'd3:    LED_RGB = 3'b111;
            3'd4:    LED_RGB = 3'b000;
            default: LED_RGB = 3'b111;
        endcase
    end

endmodule