simSetSimulator "-vcssv" -exec "/home/st15/Dv/Hw2/simv" -args
debImport "-dbdir" "/home/st15/Dv/Hw2/simv.daidir"
debLoadSimResult /home/st15/Dv/Hw2/waves.fsdb
wvCreateWindow
verdiWindowResize -win $_Verdi_1 "318" "82" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBTreeAction -win $_nTrace1 -path "tb_mem"
verdiSetActWin -dock widgetDock_<Decl._Tree>
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBTreeAction -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "ram_model"
srcTBBTreeSelect -win $_nTrace1 -path "ram_model"
srcTBTreeAction -win $_nTrace1 -path "ram_model"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBBTreeSelect -win $_nTrace1 -path "tb_mem"
srcTBTreeAction -win $_nTrace1 -path "tb_mem"
verdiDockWidgetSetCurTab -dock widgetDock_<Inst._Tree>
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "tb_mem.uut" -win $_nTrace1
srcSetScope "tb_mem.uut" -delim "." -win $_nTrace1
srcHBSelect "tb_mem.uut" -win $_nTrace1
srcHBSelect "tb_mem.unnamed\$\$_0" -win $_nTrace1
srcSetScope "tb_mem.unnamed\$\$_0" -delim "." -win $_nTrace1
srcHBSelect "tb_mem.unnamed\$\$_0" -win $_nTrace1
srcHBSelect "tb_mem.uut" -win $_nTrace1
srcSetScope "tb_mem.uut" -delim "." -win $_nTrace1
srcHBSelect "tb_mem.uut" -win $_nTrace1
srcHBSelect "tb_mem.uut" -win $_nTrace1
srcHBSelect "tb_mem" -win $_nTrace1
srcHBSelect "tb_mem" -win $_nTrace1
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "tb_mem.uut.data_in\[7:0\]"
srcSignalViewSelect "tb_mem.uut.data_in\[7:0\]"
wvCreateWindow
wvSetPosition -win $_nWave3 {("G1" 0)}
wvOpenFile -win $_nWave3 {/home/st15/Dv/Hw2/waves.fsdb}
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
srcSignalViewSelect "tb_mem.uut.data_out\[7:0\]"
srcSignalViewSelect "tb_mem.uut.data_out\[7:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
srcSignalViewSelect "tb_mem.uut.memory\[0:65535\]"
srcSignalViewSelect "tb_mem.uut.memory\[0:65535\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
wvUnknownSaveResult -win $_nWave3 -file /home/st15/Dv/Hw2/unknownSignals.txt
srcSignalViewSelect "tb_mem.uut.memory\[0:65535\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
wvUnknownSaveResult -win $_nWave3 -clear
srcHBSelect "tb_mem" -win $_nTrace1
srcSetScope "tb_mem" -delim "." -win $_nTrace1
srcHBSelect "tb_mem" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvSelectSignal -win $_nWave3 {( "G1" 1 )} 
verdiSetActWin -win $_nWave3
wvSelectGroup -win $_nWave3 {G1}
wvCut -win $_nWave3
wvSetPosition -win $_nWave3 {("G2" 0)}
wvSelectGroup -win $_nWave3 {G2}
wvCut -win $_nWave3
wvSetPosition -win $_nWave3 {("G1" 0)}
wvSelectGroup -win $_nWave3 {G1}
wvCut -win $_nWave3
wvSetPosition -win $_nWave3 {("G1" 0)}
srcSignalViewSelect "tb_mem.data_in\[7:0\]"
srcSignalViewSelect "tb_mem.data_in\[7:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
srcSignalViewSelect "tb_mem.data_out\[7:0\]"
srcSignalViewSelect "tb_mem.data_out\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
srcSignalViewSelect "tb_mem.error_count\[31:0\]"
srcSignalViewSelect "tb_mem.error_count\[31:0\]"
wvCreateWindow
wvSetPosition -win $_nWave4 {("G1" 0)}
wvOpenFile -win $_nWave4 {/home/st15/Dv/Hw2/waves.fsdb}
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave4
wvTpfCloseForm -win $_nWave4
wvGetSignalClose -win $_nWave4
wvCloseWindow -win $_nWave4
verdiSetActWin -dock widgetDock_<Signal_List>
wvTpfCloseForm -win $_nWave2
wvGetSignalClose -win $_nWave2
wvCloseWindow -win $_nWave2
viaOneSearchClose
srcSignalViewSelect "tb_mem.error_count\[31:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
srcSignalViewSelect "tb_mem.address_array\[0:0\]"
srcSignalViewSelect "tb_mem.address_array\[0:0\]"
srcSignalViewSelect "tb_mem.data_to_write_array\[0:0\]"
srcSignalViewSelect "tb_mem.data_read_expect_assoc\[7:0\]"
srcSignalViewSelect "tb_mem.data_read_expect_assoc\[7:0\]"
srcSignalViewSelect "tb_mem.data_read_queue\[7:0\]"
srcSignalViewSelect "tb_mem.data_read_queue\[7:0\]"
verdiSetActWin -win $_nWave3
wvZoomAll -win $_nWave3
wvSelectSignal -win $_nWave3 {( "G1" 2 )} 
wvSelectSignal -win $_nWave3 {( "G1" 1 )} 
srcSignalViewSelect "tb_mem.addr\[15:0\]"
srcSignalViewSelect "tb_mem.addr\[15:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
wvSetPosition -win $_nWave3 {("G1" 0)}
verdiSetActWin -win $_nWave3
wvSetPosition -win $_nWave3 {("G1" 1)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G1" 1)}
wvSetPosition -win $_nWave3 {("G1" 2)}
wvSetPosition -win $_nWave3 {("G1" 0)}
wvMoveSelected -win $_nWave3
wvSetPosition -win $_nWave3 {("G1" 0)}
wvSetPosition -win $_nWave3 {("G1" 1)}
wvSelectSignal -win $_nWave3 {( "G1" 2 )} 
wvSelectSignal -win $_nWave3 {( "G1" 3 )} 
wvSelectSignal -win $_nWave3 {( "G1" 4 )} 
wvSelectSignal -win $_nWave3 {( "G1" 1 )} 
wvSaveSignal -win $_nWave3 "/home/st15/Dv/Hw2/signal.rc"
wvReportSelSignals -win $_nWave3 -src {/home/st15/Dv/Hw2/waves.fsdb} -out \
           {/home/st15/Dv/Hw2/reportSignal.frpt} -verilog -bt \
           0.0000000000000000s -et 195.0000000000000000s
