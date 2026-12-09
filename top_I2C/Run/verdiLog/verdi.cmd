verdiWindowWorkMode -win $_Verdi_1 -formalVerification
verdiDockWidgetDisplay -dock windowDock_vcstConsole_2
srcSetPreference -vcstOpts \
           {-demo -file run.tcl -prompt vcf -fmode _default -new_verdi_comm}
verdiWindowResize -win $_Verdi_1 -5 "22" "1366" "646"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -win $_vcstConsole_2
schSetVCSTDelimiter -VHDLGenDelim "."
schUnifiedNetList
schSetVCSTDelimiter -hierDelim "."
srcSetXpropOption "tmerge"
wvSetPreference -overwrite off
wvSetPreference -getAllSignal off
simSetSimulator "-vcssv" -exec \
           "/home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/design/simv" \
           -args
debImport "-simflow" "-smart_load_kdb" "-dbdir" \
          "/home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/design/simv.daidir" \
          -autoalias
srcSetPreference -tabNum 16
srcSetBlackbox -delim . -inst "top_I2C.i_I2C_slave.cover_slave" \
           "top_I2C.i_I2C_slave.u_i2c_slave_cov"
debLoadUserDefinedFile \
           /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/verdi/constant.uddb
srcSetOptions -userAnnot on -win $_nTrace1 -field 2
opVerdiComponents -xmlstr \
           "<Command delimiter=\"/\" name=\"schSession\">
<HighlightObjs clear=\"true\"/>
</Command>
"
opVerdiComponents -xmlstr \
           "<Command delimiter=\"/\" name=\"schSession\">
<HighlightObjs>
<H_Nets>
<H_Net name=\"top_I2C/reset_n\" text=\"C:1\" color=\"2\"/>
</H_Nets>
</HighlightObjs>
</Command>
"
verdiSetActWin -dock widgetDock_<Inst._Tree>
verdiVcstSetupWizard
debRestoreSession \
           /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/verdiLog/novas_autosave.ses
verdiSetActWin -win $_vcstConsole_2
debRestoreSession \
           /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/verdiLog/novas_autosave.ses
verdiWindowBeWindow -win $_vcstConsole_2
verdiWindowRaise -win $_Verdi_1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
nsMsgSwitchTab -tab cmpl
verdiSetActWin -dock widgetDock_<Message>
nsMsgSwitchTab -tab trace
nsMsgSwitchTab -tab general
verdiSetActWin -dock widgetDock_<Inst._Tree>
debRestoreSession \
           /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/verdiLog/novas_autosave.ses
verdiSetActWin -win $_vcstConsole_2
verdiWindowResize -win $_Verdi_1 "5" "32" "1366" "646"
verdiDockWidgetHide -dock windowDock_vcstConsole_2
verdiWindowResize -win $_Verdi_1 "5" "32" "1371" "646"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -win $_vcstConsole_2
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -dock widgetDock_<Inst._Tree>
verdiWindowWorkMode -win $_Verdi_1 -formalVerification
verdiSetActWin -dock widgetDock_VCF:TaskList
verdiWindowResize -win $_Verdi_1 "0" "27" "1611" "663"
verdiSetActWin -win $_vcstConsole_2
verdiWindowSaveUserLayout -win $_Verdi_1 "UserRestart_1"
verdiVcstRestartShellApp
verdiWindowResize -win $_Verdi_1 "0" "27" "1611" "665"
verdiSetActWin -dock widgetDock_VCF:TaskList
verdiWindowRestoreUserLayout -win $_Verdi_1 "UserRestart_1"
verdiWindowResize -win $_Verdi_1 "0" "27" "1611" "665"
schSetVCSTDelimiter -VHDLGenDelim "."
schUnifiedNetList
schSetVCSTDelimiter -hierDelim "."
srcSetXpropOption "tmerge"
wvSetPreference -overwrite off
wvSetPreference -getAllSignal off
simSetSimulator "-vcssv" -exec \
           "/home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/design/simv" \
           -args
debImport "-simflow" "-smart_load_kdb" "-dbdir" \
          "/home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/design/simv.daidir" \
          -autoalias
srcSetPreference -tabNum 16
verdiWindowResize -win $_Verdi_1 "0" "27" "1611" "667"
srcSetBlackbox -delim . -inst "top_I2C.i_I2C_slave.cover_slave" \
           "top_I2C.i_I2C_slave.u_i2c_slave_cov"
debLoadUserDefinedFile \
           /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/verdi/constant.uddb
srcSetOptions -userAnnot on -win $_nTrace1 -field 2
opVerdiComponents -xmlstr \
           "<Command delimiter=\"/\" name=\"schSession\">
<HighlightObjs clear=\"true\"/>
</Command>
"
opVerdiComponents -xmlstr \
           "<Command delimiter=\"/\" name=\"schSession\">
<HighlightObjs>
<H_Nets>
<H_Net name=\"top_I2C/reset_n\" text=\"C:1\" color=\"2\"/>
</H_Nets>
</HighlightObjs>
</Command>
"
verdiWindowSaveUserLayout -win $_Verdi_1 "UserRestart_1"
verdiVcstRestartShellApp
verdiWindowRestoreUserLayout -win $_Verdi_1 "UserRestart_1"
verdiWindowResize -win $_Verdi_1 "0" "27" "1611" "667"
schSetVCSTDelimiter -VHDLGenDelim "."
schUnifiedNetList
schSetVCSTDelimiter -hierDelim "."
srcSetXpropOption "tmerge"
wvSetPreference -overwrite off
wvSetPreference -getAllSignal off
simSetSimulator "-vcssv" -exec \
           "/home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/design/simv" \
           -args
debImport "-simflow" "-smart_load_kdb" "-dbdir" \
          "/home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/design/simv.daidir" \
          -autoalias
srcSetPreference -tabNum 16
srcSetBlackbox -delim . -inst "top_I2C.i_I2C_slave.cover_slave" \
           "top_I2C.i_I2C_slave.u_i2c_slave_cov"
debLoadUserDefinedFile \
           /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/verdi/constant.uddb
srcSetOptions -userAnnot on -win $_nTrace1 -field 2
opVerdiComponents -xmlstr \
           "<Command delimiter=\"/\" name=\"schSession\">
<HighlightObjs clear=\"true\"/>
</Command>
"
opVerdiComponents -xmlstr \
           "<Command delimiter=\"/\" name=\"schSession\">
<HighlightObjs>
<H_Nets>
<H_Net name=\"top_I2C/reset_n\" text=\"C:1\" color=\"2\"/>
</H_Nets>
</HighlightObjs>
</Command>
"
verdiSetActWin -dock widgetDock_VCF:GoalList
verdiSetActWin -dock widgetDock_VCF:TaskList
verdiSetActWin -win $_vcstConsole_2
