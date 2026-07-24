## Clock Configuration System
set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS33} [get_ports clk_100mhz]
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} -add [get_ports clk_100mhz]

## Reset Button (BTN3)
set_property -dict {PACKAGE_PIN J1 IOSTANDARD LVCMOS33} [get_ports GPIO_PB_SW3]

## Binary Counter LEDs (LED_0 to LED_3)
set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS33} [get_ports {GPIO_LED[0]}]
set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS33} [get_ports {GPIO_LED[1]}]
set_property -dict {PACKAGE_PIN F1 IOSTANDARD LVCMOS33} [get_ports {GPIO_LED[2]}]
set_property -dict {PACKAGE_PIN F2 IOSTANDARD LVCMOS33} [get_ports {GPIO_LED[3]}]

## Right 7-Segment Block (Display 0 Anodes)
set_property -dict {PACKAGE_PIN D5 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_AN[0]}]
set_property -dict {PACKAGE_PIN C4 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_AN[1]}]
set_property -dict {PACKAGE_PIN C7 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_AN[2]}]
set_property -dict {PACKAGE_PIN A8 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_AN[3]}]

## Right 7-Segment Block (Display 0 Cathodes/Segments)
set_property -dict {PACKAGE_PIN D7 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_SEG[0]}]
set_property -dict {PACKAGE_PIN C5 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_SEG[1]}]
set_property -dict {PACKAGE_PIN A5 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_SEG[2]}]
set_property -dict {PACKAGE_PIN B7 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_SEG[3]}]
set_property -dict {PACKAGE_PIN A7 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_SEG[4]}]
set_property -dict {PACKAGE_PIN D6 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_SEG[5]}]
set_property -dict {PACKAGE_PIN B5 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_SEG[6]}]
set_property -dict {PACKAGE_PIN A6 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_0_SEG[7]}]

## Left 7-Segment Block (Display 1 Anodes)
set_property -dict {PACKAGE_PIN H3 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_AN[0]}]
set_property -dict {PACKAGE_PIN J4 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_AN[1]}]
set_property -dict {PACKAGE_PIN F3 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_AN[2]}]
set_property -dict {PACKAGE_PIN E4 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_AN[3]}]

## Left 7-Segment Block (Display 1 Cathodes/Segments)
set_property -dict {PACKAGE_PIN F4 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_SEG[0]}]
set_property -dict {PACKAGE_PIN J3 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_SEG[1]}]
set_property -dict {PACKAGE_PIN D2 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_SEG[2]}]
set_property -dict {PACKAGE_PIN C2 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_SEG[3]}]
set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_SEG[4]}]
set_property -dict {PACKAGE_PIN H4 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_SEG[5]}]
set_property -dict {PACKAGE_PIN D1 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_SEG[6]}]
set_property -dict {PACKAGE_PIN C1 IOSTANDARD LVCMOS33} [get_ports {GPIO_7SEG_1_SEG[7]}]

## Configuration Constraints for Error-free Bitstream Generation
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design]
set_property CONFIG_MODE SPIx4 [current_design]