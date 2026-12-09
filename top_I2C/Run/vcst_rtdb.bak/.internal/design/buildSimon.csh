#!/bin/csh -f
setenv VCS_HOME /pkgs/synopsys/current/vc_static/vcs-mx
setenv VC_STATIC_HOME /pkgs/synopsys/current/vc_static
setenv SYNOPSYS_SIM_SETUP /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/design/synopsys_sim.setup

$VCS_HOME/bin/vcs /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/design/undef_vcs.v -file /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/.internal/design/vcsCmd -Xvcstatic_extns=0x100  +warn=noSM_CCE  -error=IRRIPS  -kdb=common_elab  -Xufe=parallel:incrdump  -kdb=incopt  +warn=noKDB-ELAB-E  +warn=noELW_UNBOUND  -Xverdi_elab_opts=-saveLevel  -verdi_opts "-logdir /home/bhanusai/common/Desktop/ECE506-Project_Fall2026/top_I2C/Run/vcst_rtdb/verdi/elabcomLog " -Xvd_opts=-silent,-ssy,-ssv,-ssz,+disable_message+C00373, -full64
