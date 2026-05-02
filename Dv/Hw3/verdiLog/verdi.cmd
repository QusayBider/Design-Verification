simSetSimulator "-vcssv" -exec "/home/st15/Dv/Hw3/simv" -args
debImport "-dbdir" "/home/st15/Dv/Hw3/simv.daidir"
debLoadSimResult /home/st15/Dv/Hw3/waves.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcSignalViewSelect "adder_tb.clk"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "adder_tb.clk"
srcSignalViewSelect "adder_tb.clk"
srcSignalViewSelect "adder_tb.clk" "adder_tb.reset"
srcSignalViewSelect "adder_tb.clk" "adder_tb.reset" "adder_tb.in1\[7:0\]"
srcSignalViewSelect "adder_tb.clk" "adder_tb.reset" "adder_tb.in1\[7:0\]" \
           "adder_tb.in2\[7:0\]"
srcSignalViewSelect "adder_tb.clk" "adder_tb.reset" "adder_tb.in1\[7:0\]" \
           "adder_tb.in2\[7:0\]" "adder_tb.sum\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
verdiWindowResize -win $_Verdi_1 "1920" "31" "879" "782"
wvZoomIn -win $_nWave2
verdiSetActWin -win $_nWave2
wvZoomOut -win $_nWave2
wvSetWindowTimeUnit -win $_nWave2 0.700000 s
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvSetWindowTimeUnit -win $_nWave2 1.000000 s
debSaveSession /home/st15/Dv/Hw3/Verdi.ses -keynote \
           {invoke directory: /home/st15/Dv/Hw3
command line: -elab /home/st15/Dv/Hw3/simv.daidir/kdb.elab++ -ba 
current trace scope: adder_tb
memo:} \
           -saveDB on
debExit
