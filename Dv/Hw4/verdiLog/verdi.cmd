verdiSetActWin -dock widgetDock_<Decl._Tree>
simSetSimulator "-vcssv" -exec "/home/st15/Dv/Hw4/simv" -args
debImport "-dbdir" "/home/st15/Dv/Hw4/simv.daidir"
debLoadSimResult /home/st15/Dv/Hw4/waves.fsdb
wvCreateWindow
verdiWindowResize -win $_Verdi_1 "2320" "221" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
wvCreateWindow
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "top.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcHBSelect "top.dut" -win $_nTrace1
srcHBSelect "top.dut" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.dut" -win $_nTrace1
srcSignalView -off
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalView -off
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.tb" -win $_nTrace1
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalView -off
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top" -win $_nTrace1
srcHBSelect "top" -win $_nTrace1
srcHBSelect "top" -win $_nTrace1
srcSetScope "top" -delim "." -win $_nTrace1
srcHBSelect "top" -win $_nTrace1
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "top.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcHBSelect "top.tb" -win $_nTrace1
srcSetScope "top.tb" -delim "." -win $_nTrace1
srcHBSelect "top.tb" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.tb" -win $_nTrace1
srcSignalViewSelect "top.tb.mif" -extRefSignal
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.dut" -win $_nTrace1
srcSetScope "top.dut" -delim "." -win $_nTrace1
srcHBSelect "top.dut" -win $_nTrace1
srcHBSelect "top.dut.mif" -win $_nTrace1
srcSetScope "top.dut.mif" -delim "." -win $_nTrace1
srcHBSelect "top.dut.mif" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSort -name
srcSignalViewSort -name
srcSignalViewSelect "top.dut.mif.address\[15:0\]"
srcSignalViewSelect "top.dut.mif.address\[15:0\]" "top.dut.mif.clk"
srcSignalViewSelect "top.dut.mif.address\[15:0\]" "top.dut.mif.clk" \
           "top.dut.mif.data_in\[7:0\]"
srcSignalViewSelect "top.dut.mif.address\[15:0\]" "top.dut.mif.clk" \
           "top.dut.mif.data_in\[7:0\]" "top.dut.mif.data_out\[8:0\]"
srcSignalViewSelect "top.dut.mif.address\[15:0\]" "top.dut.mif.clk" \
           "top.dut.mif.data_in\[7:0\]" "top.dut.mif.data_out\[8:0\]" \
           "top.dut.mif.read"
srcSignalViewSelect "top.dut.mif.address\[15:0\]" "top.dut.mif.clk" \
           "top.dut.mif.data_in\[7:0\]" "top.dut.mif.data_out\[8:0\]" \
           "top.dut.mif.read" "top.dut.mif.write"
wvSetPosition -win $_nWave3 {("G1" 0)}
wvOpenFile -win $_nWave3 {/home/st15/Dv/Hw4/waves.fsdb}
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
verdiSetActWin -win $_nWave3
wvZoomAll -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
