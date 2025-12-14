read library -liberty /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib
read design -verilog uart_rx.v -golden
read design -verilog uart_rx_netlist.v -revised
set system mode lec
compare
exit
