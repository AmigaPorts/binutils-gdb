#name: WarpOS diagnoses unsupported split address relocations
#source: warpos-unsupported.s
#ld: -e _start
#target: powerpc-*-warpos*
#error: .*relocation .*R_PPC_ADDR16_HA.* is not supported
