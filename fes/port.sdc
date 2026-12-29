# FES: The five binary-divider registers start at zero.  Their first rises
# are on source rising edges 1, 2, 4, 8 and 16; keep their relative phases.
foreach {index name first half} {
    0 solomon_clk24 1 2
    1 solomon_clk12 3 4
    2 solomon_clk6  7 8
    3 solomon_clk3 15 16
    4 solomon_clk1m5 31 32
} {
    set divider_reg [get_registers "${base}|emu|GameCore|cgen|CLKS\[$index\]"]
    set divider_source [get_pins -compatibility_mode -nocase "${base}|emu|GameCore|cgen|CLKS\[$index\]|clk"]
    if {[get_collection_size $divider_reg] != 1 || [get_collection_size $divider_source] != 1} {
        error "Solomon divider $index register or source clock changed"
    }
    create_generated_clock -name $name -source $divider_source -edges [list $first [expr {$first + $half}] [expr {$first + 2 * $half}]] $divider_reg
}
# CLK4M toggles after the initial count from zero reaches six and then every
# six source cycles: first rise on source edge 7, fall on 13, rise on 19.
set divider_reg [get_registers "${base}|emu|GameCore|cgen|CLK4M"]
set divider_source [get_pins -compatibility_mode -nocase "${base}|emu|GameCore|cgen|CLK4M|clk"]
if {[get_collection_size $divider_reg] != 1 || [get_collection_size $divider_source] != 1} {
    error "Solomon 4 MHz divider register or source clock changed"
}
create_generated_clock -name solomon_clk4 -source $divider_source -edges {13 25 37} $divider_reg
