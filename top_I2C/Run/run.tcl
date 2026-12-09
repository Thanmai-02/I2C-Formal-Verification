set_fml_appmode FPV
set design top_I2C
read_file -top top_I2C -format sverilog -sva -vcs {-f ../Run/filelist}

create_clock clk -period 100
create_reset reset_n -sense low

sim_run -stable
sim_save_reset

# ---------------------------
# Basic assumptions (boolean expressions only)
# ---------------------------
fvassume -expr {reset_n !== 1'bx}
fvassume -expr {Master_enable !== 1'bx}
fvassume -expr {rd_wr_en !== 1'bx}
fvassume -expr {addr_in !== 8'hxx}
fvassume -expr {D_in !== 8'hxx}
fvassume -expr {S_in !== 3'bxxx}

# NOTE: the "no multiple writes" and "stable read address" constraints use
# ##[1:$] and |-> / $past, which fvassume cannot parse. They now live as
# assume properties in ../RTL/I2C_assume_sva.sv (added to filelist).

# ---------------------------
# PROVE
# ---------------------------
check_fv -block

report_fv -list
